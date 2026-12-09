import Mathlib.Algebra.Ring.Parity
import Mathlib.Order.Lattice.Nat

/-- The sites acted on by the bulk gate U between sites j and j + 1. -/
def garciaFernandezOpenCircuitBulkSites (j : ℕ) : Finset ℕ := {j, j + 1}

/-- The gate supports in time order for the set S of sites carrying −κ.
The order is obtained by reading the products in (42) and (53) from right to left. -/
def garciaFernandezOpenCircuit (N : ℕ) (S : Finset ℕ) : List (Finset ℕ) :=
  let bulkIndices := List.range' 1 (N - 1)
  let descending :=
    (bulkIndices.filter fun j => j ∉ S).reverse.map garciaFernandezOpenCircuitBulkSites
  if N ∈ S then
    descending ++ [{1}] ++
      (bulkIndices.filter fun j => j ∈ S).map garciaFernandezOpenCircuitBulkSites ++ [{N}]
  else
    -- Here N is outside S, so the final filter introduces no gate on bond N.
    [{N}] ++ descending ++ [{1}] ++
      ((List.range' 1 N).filter fun j => j ∈ S).map garciaFernandezOpenCircuitBulkSites

/-- Every gate gets a layer below L. Gates sharing a site keep their time order. -/
def garciaFernandezOpenCircuitRunsIn (w : List (Finset ℕ)) (L : ℕ) : Prop :=
  ∃ f : ℕ → ℕ, (∀ i < w.length, f i < L) ∧
    ∀ j < w.length, ∀ i < j,
      (w.getD i {1} ∩ w.getD j {1}).Nonempty → f i < f j

/-- The least layer count of this gate list. -/
noncomputable def garciaFernandezOpenCircuitDepth (w : List (Finset ℕ)) : ℕ :=
  sInf {L | garciaFernandezOpenCircuitRunsIn w L}

/-- The least depth over placements of exactly k sites carrying −κ in a chain of N sites. -/
noncomputable def garciaFernandezOpenCircuitMinDepth (N k : ℕ) : ℕ :=
  sInf {d | ∃ S : Finset ℕ, S ⊆ Finset.Icc 1 N ∧ S.card = k ∧
    garciaFernandezOpenCircuitDepth (garciaFernandezOpenCircuit N S) = d}

/-- Conjecture 1, equation (60). -/
def garciaFernandezOpenCircuitConjectureOne : Prop :=
  ∀ N k : ℕ, Odd N → 0 < k → k ≤ (N - 1) / 2 →
    garciaFernandezOpenCircuitMinDepth N k = (N + 3) / 2 - k

/-- Conjecture 2, equation (62). -/
def garciaFernandezOpenCircuitConjectureTwo : Prop :=
  ∀ N k : ℕ, Even N → 0 < k → k ≤ N / 2 →
    garciaFernandezOpenCircuitMinDepth N k = (N + 4) / 2 - k

/-- The two minimum-depth formulas in §3.2.1 of arXiv:2607.02093v1. -/
def wishpool_target_prop : Prop :=
  garciaFernandezOpenCircuitConjectureOne ∧ garciaFernandezOpenCircuitConjectureTwo
