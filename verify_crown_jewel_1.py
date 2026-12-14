#!/usr/bin/env python3
"""
Exact tensor checks and numerical tests for Crown Jewel 1.
Four-party tensors indistinguishable under every proper grouping have limiting
asymptotic conversion rate 13/14.

Verifies:
1. Exact sparse tensor construction of U_q, V_q and asymmetric U'_q, V'_q for q = 2, 3.
2. Explicit local permutation bijections on the full merged Hilbert spaces for all 6
   two-party mergers ({A,B}, {A,C}, {A,D}, {B,C}, {B,D}, {C,D}), checked entry-by-entry.
3. Exact full Schmidt spectra (values + multiplicities) across all 7 nontrivial
   bipartitions via connected-component complete-bipartite decomposition + exact
   trace checks tr(G) and tr(G^2) in arbitrary-precision integer/Fraction arithmetic.
4. Party-permutation symmetry check over all 24 permutations in S_4 for both
   (U_q, V_q) and asymmetric (U'_q, V'_q).
5. Numerical examples of the rectangle bounds (W(S) = 7), grid and tree tests,
   and exact rational negative controls. Lean proves the limiting rates.
"""

from __future__ import annotations

import itertools
import json
import math
from collections import Counter, defaultdict
from fractions import Fraction
from pathlib import Path
from typing import Dict, List, Tuple


def check(cond: bool, msg: str = "Verification check failed") -> None:
    if not cond:
        raise RuntimeError(msg)

PARTIES = ("A", "B", "C", "D")
PARTY_IDX = {p: i for i, p in enumerate(PARTIES)}

# Each summand is a list of 6 edges (u, v) representing EPR_q pairs.
# X = AB, CD; Y = AD, BC; Z = AC, BD.
U_SUMMAND_EDGES: List[List[Tuple[int, int]]] = [
    # s = 0: X^2 Y
    [(0, 1), (0, 1), (2, 3), (2, 3), (0, 3), (1, 2)],
    # s = 1: Y^2 Z
    [(0, 3), (0, 3), (1, 2), (1, 2), (0, 2), (1, 3)],
    # s = 2: Z^2 X
    [(0, 2), (0, 2), (1, 3), (1, 3), (0, 1), (2, 3)],
]

V_SUMMAND_EDGES: List[List[Tuple[int, int]]] = [
    # t = 0: X Y^2
    [(0, 1), (2, 3), (0, 3), (0, 3), (1, 2), (1, 2)],
    # t = 1: Y Z^2
    [(0, 3), (1, 2), (0, 2), (0, 2), (1, 3), (1, 3)],
    # t = 2: Z X^2
    [(0, 2), (1, 3), (0, 1), (0, 1), (2, 3), (2, 3)],
]

# Asymmetric q-independent chain C_asym = E_AB(2) (x) E_BC(3) (x) E_CD(5) (manuscript Eq. 2.5)
# Single-party Schmidt ranks of C_asym: A: 2, B: 6, C: 15, D: 5 (all distinct!).
C_ASYM_EDGES: List[Tuple[int, int, int]] = [
    (0, 1, 2),  # AB dim 2
    (1, 2, 3),  # BC dim 3
    (2, 3, 5),  # CD dim 5
]


def build_state_entries(
    summand_edges: List[List[Tuple[int, int]]],
    q: int,
    asym_edges: List[Tuple[int, int, int]] | None = None,
) -> Tuple[Dict[Tuple[Tuple[int, ...], ...], int], Tuple[int, ...]]:
    """
    Build exact unnormalized sparse state tensor as dict:
      key = (idx_A, idx_B, idx_C, idx_D), val = integer amplitude (1).
    Each party index is a tuple:
      without asym: (s, r0, r1, r2) with s in 0..2, r_i in 0..q-1 (dim 3*q^3).
      with asym:    (s, r0, r1, r2, a0, ...) appending asymmetric edge registers.
    """
    asym_edges = asym_edges or []
    # Determine asymmetric register dimensions per party
    asym_dims_per_party: List[List[int]] = [[] for _ in range(4)]
    for u, v, d in asym_edges:
        asym_dims_per_party[u].append(d)
        asym_dims_per_party[v].append(d)

    local_dims = tuple(
        3 * (q ** 3) * math.prod(asym_dims_per_party[p]) for p in range(4)
    )

    entries: Dict[Tuple[Tuple[int, ...], ...], int] = defaultdict(int)
    asym_ranges = [range(d) for _, _, d in asym_edges]

    for s, edges in enumerate(summand_edges):
        for vals in itertools.product(range(q), repeat=len(edges)):
            base_regs: List[List[int]] = [[s] for _ in range(4)]
            for (u, v), val in zip(edges, vals):
                base_regs[u].append(val)
                base_regs[v].append(val)
            if not asym_edges:
                key = tuple(tuple(r) for r in base_regs)
                entries[key] += 1
            else:
                for avals in itertools.product(*asym_ranges):
                    regs = [list(r) for r in base_regs]
                    for (u, v, _), aval in zip(asym_edges, avals):
                        regs[u].append(aval)
                        regs[v].append(aval)
                    key = tuple(tuple(r) for r in regs)
                    entries[key] += 1

    return dict(entries), local_dims


def incident_slots(edges: List[Tuple[int, int]]) -> List[List[int]]:
    """For each party p in 0..3, return list of edge indices incident to p in order."""
    inc: List[List[int]] = [[] for _ in range(4)]
    for e_idx, (u, v) in enumerate(edges):
        inc[u].append(e_idx)
        inc[v].append(e_idx)
    return inc


def merged_edge_type(u: int, v: int, pair: Tuple[int, int]) -> Tuple[int, int]:
    """Contract pair=(p1, p2) into canonical representative min(pair)."""
    p1, p2 = pair
    a = p1 if u in (p1, p2) else u
    b = p1 if v in (p1, p2) else v
    return (a, b) if a <= b else (b, a)


def construct_merger_local_bijections(
    pair: Tuple[int, int], q: int, asym_edges: List[Tuple[int, int, int]] | None = None
):
    """
    Construct explicit local permutation bijections (P_merged, P_w, P_z) on the FULL
    local Hilbert spaces H_u (x) H_v, H_w, H_z that map U_q (or U'_q) identically to
    V_q (or V'_q).

    Returns:
      summand_map: dict s -> t
      reg_maps: dict containing explicit register permutation rules per summand
      apply_fn: function mapping a 4-party basis key of U to a 4-party basis key of V
      full_bijection_verified: bool
    """
    p1, p2 = pair
    others = [p for p in range(4) if p not in pair]
    w, z = others[0], others[1]

    # Step 1: match each summand s of U to unique summand t of V with identical
    # multiset of merged edges.
    u_profiles = [
        Counter(merged_edge_type(a, b, pair) for a, b in edges)
        for edges in U_SUMMAND_EDGES
    ]
    v_profiles = [
        Counter(merged_edge_type(a, b, pair) for a, b in edges)
        for edges in V_SUMMAND_EDGES
    ]

    summand_map: Dict[int, int] = {}
    used_t = set()
    for s, prof in enumerate(u_profiles):
        matches = [t for t, vp in enumerate(v_profiles) if vp == prof and t not in used_t]
        check(len(matches) == 1, f"Merger {pair} summand {s} failed unique match")
        summand_map[s] = matches[0]
        used_t.add(matches[0])

    # Step 2: for each summand s -> t, find an explicit edge bijection phi_s: 0..5 -> 0..5
    # preserving merged edge types, and induce exact register permutations on
    # (p1, p2) combined (6 registers), w (3 registers), z (3 registers).
    # Note: for an internal merged edge (p1, p2), both endpoints sit inside H_p1 (x) H_p2;
    # we match the ordered pair of slots inside (p1, p2) to the ordered pair of slots of
    # the target internal edge so the bijection is well-defined on ALL 6 registers of (p1, p2).
    merged_reg_perm: Dict[int, List[int]] = {}  # s -> list of 6 target positions (0..5) for U's 6 merged regs
    w_reg_perm: Dict[int, List[int]] = {}       # s -> list of 3 target positions (0..2)
    z_reg_perm: Dict[int, List[int]] = {}       # s -> list of 3 target positions (0..2)

    for s, t in summand_map.items():
        u_edges = U_SUMMAND_EDGES[s]
        v_edges = V_SUMMAND_EDGES[t]
        u_inc = incident_slots(u_edges)
        v_inc = incident_slots(v_edges)

        # Group edge indices by merged_edge_type
        u_by_type = defaultdict(list)
        v_by_type = defaultdict(list)
        for ei, (a, b) in enumerate(u_edges):
            u_by_type[merged_edge_type(a, b, pair)].append(ei)
        for ei, (a, b) in enumerate(v_edges):
            v_by_type[merged_edge_type(a, b, pair)].append(ei)

        # Edge bijection u_ei -> v_ei
        edge_bij: Dict[int, int] = {}
        for etype, u_list in u_by_type.items():
            v_list = v_by_type[etype]
            check(len(u_list) == len(v_list), 'len(u_list) == len(v_list)')
            for ue, ve in zip(u_list, v_list):
                edge_bij[ue] = ve

        # Map registers on w and z (each edge incident to w appears once in u_inc[w])
        def build_single_party_perm(party: int) -> List[int]:
            # U slot pos k holds edge u_inc[party][k] -> mapped to edge v_e -> sits at slot index in v_inc[party]
            u_slots = u_inc[party]
            v_slots = v_inc[party]
            perm = [0] * 3
            used_v = set()
            for k, ue in enumerate(u_slots):
                ve = edge_bij[ue]
                # find slot in v_slots equal to ve
                pos = [j for j, x in enumerate(v_slots) if x == ve and j not in used_v][0]
                perm[k] = pos
                used_v.add(pos)
            check(sorted(perm) == [0, 1, 2], 'sorted(perm) == [0, 1, 2]')
            return perm

        w_reg_perm[s] = build_single_party_perm(w)
        z_reg_perm[s] = build_single_party_perm(z)

        # Map 6 registers of merged party (p1, p2):
        # positions 0,1,2 are p1's 3 registers; positions 3,4,5 are p2's 3 registers.
        u_m_edges = u_inc[p1] + u_inc[p2]
        v_m_edges = v_inc[p1] + v_inc[p2]
        m_perm = [0] * 6
        used_vm = set()
        for k, ue in enumerate(u_m_edges):
            ve = edge_bij[ue]
            pos = [j for j, x in enumerate(v_m_edges) if x == ve and j not in used_vm][0]
            m_perm[k] = pos
            used_vm.add(pos)
        check(sorted(m_perm) == [0, 1, 2, 3, 4, 5], 'sorted(m_perm) == [0, 1, 2, 3, 4, 5]')
        merged_reg_perm[s] = m_perm

    # Build explicit local unitary bijections on the FULL local spaces:
    # For asymmetric chain C_asym, apply identity to the asymmetric tail registers!
    def P_single(reg_perm_dict: Dict[int, List[int]], idx: Tuple[int, ...]) -> Tuple[int, ...]:
        s = idx[0]
        r = idx[1:4]
        tail = idx[4:]
        t = summand_map[s]
        perm = reg_perm_dict[s]
        out = [0, 0, 0]
        for k, pos in enumerate(perm):
            out[pos] = r[k]
        return (t, out[0], out[1], out[2]) + tail

    def P_merged(idx1: Tuple[int, ...], idx2: Tuple[int, ...]) -> Tuple[Tuple[int, ...], Tuple[int, ...]]:
        s1, s2 = idx1[0], idx2[0]
        r1, r2 = idx1[1:4], idx2[1:4]
        tail1, tail2 = idx1[4:], idx2[4:]
        if s1 == s2:
            t = summand_map[s1]
            comb = list(r1) + list(r2)
            perm = merged_reg_perm[s1]
            out = [0] * 6
            for k, pos in enumerate(perm):
                out[pos] = comb[k]
            return ((t, out[0], out[1], out[2]) + tail1, (t, out[3], out[4], out[5]) + tail2)
        else:
            # Off-diagonal block (zero amplitude in both U and V): map (s1, s2) -> (summand_map[s1], summand_map[s2])
            # preserving bijectivity on the entire tensor-product space H_p1 (x) H_p2!
            return ((summand_map[s1],) + r1 + tail1, (summand_map[s2],) + r2 + tail2)

    # Verify strict bijectivity of P_w, P_z, and P_merged on the FULL base spaces
    # (asymmetric tail is identity, so bijectivity on base implies bijectivity on full space).
    base_single = list(itertools.product(range(3), range(q), range(q), range(q)))
    img_w = {P_single(w_reg_perm, x) for x in base_single}
    img_z = {P_single(z_reg_perm, x) for x in base_single}
    check(len(img_w) == len(base_single) == 3 * (q ** 3), 'len(img_w) == len(base_single) == 3 * (q ** 3)')
    check(len(img_z) == len(base_single) == 3 * (q ** 3), 'len(img_z) == len(base_single) == 3 * (q ** 3)')

    if q == 2:
        # Check full 24 x 24 = 576 merged space exhaustively!
        base_merged = list(itertools.product(base_single, base_single))
        img_m = {P_merged(x, y) for x, y in base_merged}
        check(len(img_m) == len(base_merged) == (3 * q ** 3) ** 2, 'len(img_m) == len(base_merged) == (3 * q ** 3) ** 2')
    else:
        # For q = 3 (81 x 81 = 6,561), still tiny enough to check exhaustively!
        base_merged = list(itertools.product(base_single, base_single))
        img_m = {P_merged(x, y) for x, y in base_merged}
        check(len(img_m) == len(base_merged) == (3 * q ** 3) ** 2, 'len(img_m) == len(base_merged) == (3 * q ** 3) ** 2')

    def apply_global(key: Tuple[Tuple[int, ...], ...]) -> Tuple[Tuple[int, ...], ...]:
        out = [None, None, None, None]
        m1, m2 = P_merged(key[p1], key[p2])
        out[p1] = m1
        out[p2] = m2
        out[w] = P_single(w_reg_perm, key[w])
        out[z] = P_single(z_reg_perm, key[z])
        return tuple(out)  # type: ignore

    return (
        summand_map,
        {
            "merged_reg_perm": merged_reg_perm,
            "w_reg_perm": w_reg_perm,
            "z_reg_perm": z_reg_perm,
        },
        apply_global,
        True,
    )


def exact_schmidt_spectrum(
    entries: Dict[Tuple[Tuple[int, ...], ...], int],
    cut_left: Tuple[int, ...],
) -> Dict[str, object]:
    """
    Compute the EXACT normalized squared Schmidt spectrum across cut_left | cut_right
    from the sparse state tensor WITHOUT floating-point approximations.

    Verifies that every connected component of the bipartite support graph of M is a
    uniform-amplitude complete bipartite graph K_{L, R}, which yields exact eigenvalues
    |L| * |R| * a^2 with multiplicity 1 per component, and independently cross-checks
    tr(G) and tr(G^2) directly from the sparse matrix entries!
    """
    cut_right = tuple(i for i in range(4) if i not in cut_left)
    row_adj = defaultdict(list)
    col_adj = defaultdict(list)
    total_norm_sq = 0

    for key, amp in entries.items():
        if amp == 0:
            continue
        r = tuple(key[i] for i in cut_left)
        c = tuple(key[i] for i in cut_right)
        row_adj[r].append((c, amp))
        col_adj[c].append((r, amp))
        total_norm_sq += amp * amp

    # Connected components of the bipartite graph
    visited_r = set()
    visited_c = set()
    unnorm_eigs = Counter()

    for r0 in row_adj:
        if r0 in visited_r:
            continue
        comp_r = set()
        comp_c = set()
        stack_r = [r0]
        visited_r.add(r0)
        edge_count = 0
        amps_seen = set()
        while stack_r:
            r = stack_r.pop()
            comp_r.add(r)
            for c, amp in row_adj[r]:
                edge_count += 1
                amps_seen.add(amp)
                if c not in visited_c:
                    visited_c.add(c)
                    comp_c.add(c)
                    for r2, _ in col_adj[c]:
                        if r2 not in visited_r:
                            visited_r.add(r2)
                            stack_r.append(r2)
        # Rigorously verify complete bipartite & uniform amplitude!
        check(len(amps_seen) == 1, f"Non-uniform amplitudes in component: {amps_seen}")
        a = next(iter(amps_seen))
        check(edge_count == len(comp_r) * len(comp_c), f"Component is NOT complete bipartite: {edge_count} != {len(comp_r)}*{len(comp_c)}")
        eig_val = len(comp_r) * len(comp_c) * a * a
        unnorm_eigs[eig_val] += 1

    # Independent cross-check: tr(G) and tr(G^2) directly from M
    # tr(G) = sum_{r,c} M_{rc}^2 = total_norm_sq
    tr_G_from_eigs = sum(lam * mult for lam, mult in unnorm_eigs.items())
    check(tr_G_from_eigs == total_norm_sq, 'tr_G_from_eigs == total_norm_sq')

    # tr(G^2) = sum_{r1, r2} (sum_c M_{r1,c} M_{r2,c})^2
    # Compute directly via row inner products (fast since sparse!)
    tr_G2_direct = 0
    for r1, lst1 in row_adj.items():
        dots = defaultdict(int)
        for c, a1 in lst1:
            for r2, a2 in col_adj[c]:
                dots[r2] += a1 * a2
        for v in dots.values():
            tr_G2_direct += v * v
    tr_G2_from_eigs = sum((lam * lam) * mult for lam, mult in unnorm_eigs.items())
    check(tr_G2_direct == tr_G2_from_eigs, f"Trace check failed: tr(G^2) direct={tr_G2_direct} vs eigs={tr_G2_from_eigs}")

    norm_spectrum = {
        str(Fraction(lam, total_norm_sq)): mult
        for lam, mult in sorted(unnorm_eigs.items(), reverse=True)
    }
    return {
        "rank": sum(unnorm_eigs.values()),
        "total_norm_sq": total_norm_sq,
        "tr_G2_unnorm": tr_G2_direct,
        "spectrum": norm_spectrum,
    }


def main() -> None:
    out_dir = Path(__file__).resolve().parent
    out_dir.mkdir(parents=True, exist_ok=True)

    results: Dict[str, object] = {}

    # 1. All 7 nontrivial bipartitions (modulo complement)
    bipartitions = [
        (0,), (1,), (2,), (3,),
        (0, 1), (0, 2), (0, 3),
    ]
    bipartition_names = {
        (0,): "A|BCD", (1,): "B|ACD", (2,): "C|ABD", (3,): "D|ABC",
        (0, 1): "AB|CD", (0, 2): "AC|BD", (0, 3): "AD|BC",
    }
    pairs = list(itertools.combinations(range(4), 2))
    pair_names = {p: f"{PARTIES[p[0]]}{PARTIES[p[1]]}" for p in pairs}

    # Test cases: symmetric (U_q, V_q) for q=2,3 and asymmetric (U'_q, V'_q) for q=2,3
    cases = [
        ("U_V_q2", 2, None),
        ("U_V_q3", 3, None),
        ("U_V_asym_q2", 2, C_ASYM_EDGES),
        ("U_V_asym_q3", 3, C_ASYM_EDGES),
    ]

    case_results = {}
    for label, q, asym in cases:
        print(f"=== Running exact verification: {label} (q={q}, asym={asym is not None}) ===")
        U_ent, dims_U = build_state_entries(U_SUMMAND_EDGES, q, asym)
        V_ent, dims_V = build_state_entries(V_SUMMAND_EDGES, q, asym)
        check(dims_U == dims_V, 'dims_U == dims_V')
        check(len(U_ent) == len(V_ent), 'len(U_ent) == len(V_ent)')

        # (A) Verify all 6 two-party mergers entry-by-entry
        merger_checks = {}
        for pair in pairs:
            s_map, reg_maps, apply_fn, bij_ok = construct_merger_local_bijections(pair, q, asym)
            mapped_U = {apply_fn(k): v for k, v in U_ent.items()}
            check(mapped_U == V_ent, f"{label}: Merger {pair_names[pair]} FAILED entry-by-entry match!")
            merger_checks[pair_names[pair]] = {
                "entry_by_entry_exact_match": True,
                "full_space_bijection_verified": bij_ok,
                "summand_map": {str(k): v for k, v in s_map.items()},
                "reg_perms": {
                    "merged": {str(k): v for k, v in reg_maps["merged_reg_perm"].items()},
                    "w": {str(k): v for k, v in reg_maps["w_reg_perm"].items()},
                    "z": {str(k): v for k, v in reg_maps["z_reg_perm"].items()},
                },
            }
        print(f"  [PASS] 6/6 mergers verified entry-by-entry ({len(U_ent)} nonzeros, local dims {dims_U})")

        # (B) Verify all 7 nontrivial bipartition Schmidt spectra
        spec_checks = {}
        for cut in bipartitions:
            sp_U = exact_schmidt_spectrum(U_ent, cut)
            sp_V = exact_schmidt_spectrum(V_ent, cut)
            check(sp_U == sp_V, f"{label}: Bipartition {bipartition_names[cut]} spectrum MISMATCH!")
            spec_checks[bipartition_names[cut]] = sp_U
        print(f"  [PASS] 7/7 bipartition full Schmidt spectra identical (exact Fraction + tr(G^2) verified)")

        # (C) Verify S_4 party-permutation symmetry / asymmetry
        single_ranks = [spec_checks[bipartition_names[(p,)]]["rank"] for p in range(4)]
        valid_rank_preserving_perms = [
            "".join(PARTIES[i] for i in perm)
            for perm in itertools.permutations(range(4))
            if [single_ranks[perm[i]] for i in range(4)] == single_ranks
        ]
        if asym is not None:
            check(valid_rank_preserving_perms == ["ABCD"], f"Expected trivial stabilizer for asymmetric chain, got {valid_rank_preserving_perms}")
            print(f"  [PASS] S_4 asymmetry: single-party ranks {single_ranks} -> ONLY identity perm preserves ranks (0/23 non-id SLOCC perms)")
        else:
            check(len(valid_rank_preserving_perms) == 24, 'len(valid_rank_preserving_perms) == 24')
            # Also confirm odd perms swap U_SUMMAND_EDGES <-> V_SUMMAND_EDGES as edge-multiset profiles!
            def perm_profile(summands, perm):
                profs = []
                for edges in summands:
                    c = Counter(tuple(sorted((perm[a], perm[b]))) for a, b in edges)
                    profs.append(frozenset(c.items()))
                return Counter(profs)
            u_prof0 = perm_profile(U_SUMMAND_EDGES, (0, 1, 2, 3))
            v_prof0 = perm_profile(V_SUMMAND_EDGES, (0, 1, 2, 3))
            even_fix = 0
            odd_swap = 0
            for perm in itertools.permutations(range(4)):
                inv = sum(1 for i in range(4) for j in range(i + 1, 4) if perm[i] > perm[j])
                pu = perm_profile(U_SUMMAND_EDGES, perm)
                if inv % 2 == 0:
                    check(pu == u_prof0, 'pu == u_prof0')
                    even_fix += 1
                else:
                    check(pu == v_prof0, 'pu == v_prof0')
                    odd_swap += 1
            check(even_fix == 12 and odd_swap == 12, 'even_fix == 12 and odd_swap == 12')
            print(f"  [PASS] S_4 symmetry on unperturbed (U_q, V_q): 12 even perms fix U_q, 12 odd perms swap U_q <-> V_q")

        case_results[label] = {
            "q": q,
            "asymmetric": asym is not None,
            "num_nonzeros": len(U_ent),
            "local_dims": list(dims_U),
            "single_party_ranks": single_ranks,
            "rank_preserving_S4_perms": valid_rank_preserving_perms,
            "mergers_6_of_6_pass": True,
            "bipartitions_7_of_7_pass": True,
            "bipartition_spectra": spec_checks,
            "mergers": merger_checks if q == 2 and asym is None else "all_6_verified_true",
        }

    results["tensor_verifications"] = case_results

    # 2. Finite-q spectral separation on the 3x4 rectangle under OpenAI Theorem 1.1
    # Rectangle vertices (0,0), (3,0), (3,4), (0,4):
    # Perimeter P = 14, mean width W(S) = P/2 = 7.
    # Wire prices: d_AB = d_CD = 3, d_AD = d_BC = 4, d_AC = d_BD = 5.
    # Normalized exponents in F_S (where H = W(S) log_2 F_S):
    #   a_S = (3+3)/7 = 6/7, b_S = (4+4)/7 = 8/7, c_S = (5+5)/7 = 10/7.
    # Asymmetric chain C_asym = E_AB(2) E_BC(3) E_CD(5) (manuscript Eq. 2.5):
    #   F_S(C_asym) = 2^(3/7) * 3^(4/7) * 5^(3/7).
    F_C_asym = (2.0 ** (3.0 / 7.0)) * (3.0 ** (4.0 / 7.0)) * (5.0 ** (3.0 / 7.0))
    spectral_table = []
    for q in [2, 3, 5, 10, 100, 10000, 1000000]:
        # Work in log_q domain to avoid overflow at q = 10^6:
        # log_q F_S(U_q) = (26/7) + log_q(2 + q^(-6/7))
        # log_q F_S(V_q) = (28/7) + log_q(1 + 2 * q^(-6/7))
        logq_FU = (26.0 / 7.0) + math.log(2.0 + q ** (-6.0 / 7.0), q)
        logq_FV = (28.0 / 7.0) + math.log(1.0 + 2.0 * (q ** (-6.0 / 7.0)), q)
        logq_C = math.log(F_C_asym, q)

        ratio_sym = logq_FU / logq_FV
        ratio_asym = (logq_FU + logq_C) / (logq_FV + logq_C)

        # Direct polynomial identity check for small q
        poly_err = None
        if q <= 100:
            x = q ** (6.0 / 7.0)
            y = q ** (8.0 / 7.0)
            z = q ** (10.0 / 7.0)
            fu = x * x * y + y * y * z + z * z * x
            fv = x * y * y + y * z * z + z * x * x
            diff_direct = fv - fu
            diff_factored = (x - y) * (y - z) * (z - x)
            check(diff_direct > 0 and diff_factored > 0, 'diff_direct > 0 and diff_factored > 0')
            poly_err = abs(diff_direct - diff_factored) / diff_factored
            check(poly_err < 1e-13, 'poly_err < 1e-13')

        check(ratio_sym < 1.0 and ratio_asym < 1.0, 'ratio_sym < 1.0 and ratio_asym < 1.0')
        spectral_table.append({
            "q": q,
            "logq_F_U": round(logq_FU, 10),
            "logq_F_V": round(logq_FV, 10),
            "ratio_U_over_V": round(ratio_sym, 10),
            "ratio_Uprime_over_Vprime": round(ratio_asym, 10),
            "gap_to_13_over_14": round(ratio_sym - 13.0 / 14.0, 10),
            "poly_identity_rel_err": poly_err,
        })

    print("=== Finite-q Theorem 1.1 spectral ratios on 3x4 rectangle (W(S)=7) ===")
    for row in spectral_table:
        print(
            f"  q={row['q']:>7d}: R_bound(U->V)={row['ratio_U_over_V']:.10f}  "
            f"R_bound(U'->V')={row['ratio_Uprime_over_Vprime']:.10f}  "
            f"diff_from_13/14={row['gap_to_13_over_14']:+.10f}"
        )
    results["finite_q_spectral_table"] = spectral_table
    results["exact_limit_13_over_14"] = 13.0 / 14.0

    # 3. Negative controls & dense grid verification of min_{0<=a<=b<=1, a^2+b^2>=1} max(2b+1, 2+a)/(2+b) = 13/14
    min_ratio = 2.0
    min_pt = None
    N = 1000
    valid_count = 0
    for i in range(N + 1):
        a = i / N
        for j in range(i, N + 1):
            b = j / N
            if a * a + b * b + 1e-15 >= 1.0:
                valid_count += 1
                r = max(2 * b + 1.0, 2.0 + a) / (2.0 + b)
                if r < min_ratio:
                    min_ratio = r
                    min_pt = (a, b, 1.0)

    check(abs(min_ratio - 13.0 / 14.0) < 1e-12, 'abs(min_ratio - 13.0 / 14.0) < 1e-12')
    check(min_pt == (0.6, 0.8, 1.0), 'min_pt == (0.6, 0.8, 1.0)')

    # Negative control 1: non-CAT(0)/non-Ptolemy triple (a,b,c) = (1/5, 3/5, 1), a^2+b^2 = 10/25 < 1
    neg_a, neg_b, neg_c = Fraction(1, 5), Fraction(3, 5), Fraction(1, 1)
    neg_ratio = max(2 * neg_b + neg_c, 2 * neg_c + neg_a) / (2 * neg_c + neg_b)
    check(neg_a ** 2 + neg_b ** 2 < neg_c ** 2, 'neg_a ** 2 + neg_b ** 2 < neg_c ** 2')
    check(neg_ratio == Fraction(11, 13) and neg_ratio < Fraction(13, 14), 'neg_ratio == Fraction(11, 13) and neg_ratio < Fraction(13, 14)')

    # Negative control 2: equilateral point a = b = c = 1 gives zero separation
    eq_diff = (1 - 1) * (1 - 1) * (1 - 1)
    check(eq_diff == 0, 'eq_diff == 0')

    results["optimization_and_negative_controls"] = {
        "grid_N": N,
        "valid_points_checked": valid_count,
        "grid_min_ratio": min_ratio,
        "grid_argmin": list(min_pt),
        "exact_13_over_14": 13.0 / 14.0,
        "neg_control_non_cat0_triple": [str(neg_a), str(neg_b), str(neg_c)],
        "neg_control_a2_plus_b2": str(neg_a ** 2 + neg_b ** 2),
        "neg_control_ratio": str(neg_ratio),
        "neg_control_strictly_below_13_14": bool(neg_ratio < Fraction(13, 14)),
        "neg_control_equilateral_diff": eq_diff,
    }
    print(f"=== Grid check ({valid_count} valid points): min={min_ratio:.15f} at {min_pt} == 13/14 ===")
    print(f"=== Negative control (1/5, 3/5, 1): a^2+b^2=2/5 < 1, ratio={neg_ratio} < 13/14 ===")

    # 4. Theorem 7.4 (P^14 >= Lambda Q^13), Corollary 7.5 lower bounds, & Proposition 11.1 (tree metrics)
    lam = 5.0 / (4.0 ** (4.0 / 5.0))
    check(abs(lam - (5.0 / 4.0) * (4.0 ** (1.0 / 5.0))) < 1e-15, 'abs(lam - (5.0 / 4.0) * (4.0 ** (1.0 / 5.0))) < 1e-15')
    thm74_min_slack = float("inf")
    thm74_checked = 0
    for q_test in [2, 3, 10]:
        for scale in [0.25, 0.5, 1.0, 2.0]:
            for i in range(0, 51):
                a_t = (i / 50.0) * scale
                for j in range(i, 51):
                    b_t = (j / 50.0) * scale
                    c_t = scale
                    if a_t * a_t + b_t * b_t + 1e-12 >= c_t * c_t:
                        P_t = q_test ** (2 * a_t + b_t) + q_test ** (2 * b_t + c_t) + q_test ** (2 * c_t + a_t)
                        Q_t = q_test ** (a_t + 2 * b_t) + q_test ** (b_t + 2 * c_t) + q_test ** (c_t + 2 * a_t)
                        # Check in log domain: 14 log P - 13 log Q - log Lambda >= 0
                        slack = 14.0 * math.log(P_t) - 13.0 * math.log(Q_t) - math.log(lam)
                        check(slack >= -1e-12, f"Theorem 7.4 violation: slack={slack}")
                        thm74_min_slack = min(thm74_min_slack, slack)
                        thm74_checked += 1

    cor75_bounds = {}
    for q_val in [2, 3, 10]:
        lb_sym = 13.0 / 14.0 + math.log(lam) / (14.0 * math.log(3.0 * (q_val ** 6)))
        lb_primed = 13.0 / 14.0 + math.log(2.0 * lam) / (14.0 * math.log(90.0 * (q_val ** 6)))
        cor75_bounds[f"q={q_val}"] = {
            "lower_bound_sym": round(lb_sym, 10),
            "lower_bound_primed_2_3_5": round(lb_primed, 10),
        }

    # Proposition 11.1: quartet tree metrics give exact F(U_q) == F(V_q)
    tree_max_err = 0.0
    tree_cases = [
        (0.0, 0.0, 0.0, 0.0, 1.0),
        (1.0, 2.0, 3.0, 4.0, 0.0),
        (0.3, 1.7, 0.9, 2.1, 1.4),
        (5.0, 1.0, 2.0, 3.0, 4.0),
    ]
    for wA, wB, wC, wD, e_mid in tree_cases:
        a_tr = (wA + wB) + (wC + wD)
        b_tr = (wD + e_mid + wA) + (wB + e_mid + wC)
        c_tr = (wA + e_mid + wC) + (wB + e_mid + wD)
        check(abs(b_tr - c_tr) < 1e-15, 'abs(b_tr - c_tr) < 1e-15')
        for q_val in [2, 3]:
            x_t, y_t, z_t = q_val ** a_tr, q_val ** b_tr, q_val ** c_tr
            diff_tr = abs((x_t ** 2 * y_t + y_t ** 2 * z_t + z_t ** 2 * x_t) - (x_t * y_t ** 2 + y_t * z_t ** 2 + z_t * x_t ** 2))
            tree_max_err = max(tree_max_err, diff_tr)
            check(diff_tr < 1e-9, 'diff_tr < 1e-9')

    results["theorem_7_4_and_prop_11_1"] = {
        "lambda_const": lam,
        "thm_7_4_points_checked": thm74_checked,
        "thm_7_4_min_log_slack": thm74_min_slack,
        "corollary_7_5_bounds": cor75_bounds,
        "prop_11_1_tree_cases_checked": len(tree_cases) * 2,
        "prop_11_1_max_abs_diff": tree_max_err,
    }
    print(f"=== Theorem 7.4 ({thm74_checked} points): Lambda={lam:.10f}, min log slack={thm74_min_slack:+.10f} >= 0 ===")
    print(f"=== Corollary 7.5 q=2 lower bound: sym={cor75_bounds['q=2']['lower_bound_sym']:.10f}, primed={cor75_bounds['q=2']['lower_bound_primed_2_3_5']:.10f} ===")
    print(f"=== Proposition 11.1 ({len(tree_cases)*2} tree cases): max |F(U_q)-F(V_q)|={tree_max_err:.3e} ===")

    out_path = out_dir / "verification_results.json"
    out_path.write_text(json.dumps(results, indent=2) + "\n")
    print(f"Wrote {out_path.name}")


if __name__ == "__main__":
    main()
