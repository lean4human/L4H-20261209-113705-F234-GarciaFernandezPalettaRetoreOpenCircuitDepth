-- trureturing-ref: 00f7ca9c29e5b5e4a8063250a8fce59c7c0a4098
import Target
import Mathlib.Data.List.GetD
import D5.S3.Quantum.Dynamics.OpenIntegrableCircuitDepthRefutation

open D5.S3.Quantum.Dynamics

private theorem circuit_sites (N : ℕ) (S : Finset ℕ) :
    (OpenIntegrableCircuitDepthRefutation.circuit N S).map
        (OpenIntegrableCircuitDepthRefutation.Gate.sites N) =
      garciaFernandezOpenCircuit N S := by
  -- Both constructions enumerate the bulk bonds from 1 to N - 1.
  by_cases h : N ∈ S <;>
    simp [OpenIntegrableCircuitDepthRefutation.circuit,
      garciaFernandezOpenCircuit, garciaFernandezOpenCircuitBulkSites,
      OpenIntegrableCircuitDepthRefutation.Gate.sites, Function.comp_def, h]

private theorem runsIn_sites (N : ℕ) (w : List OpenIntegrableCircuitDepthRefutation.Gate)
    (L : ℕ) :
    garciaFernandezOpenCircuitRunsIn
        (w.map (OpenIntegrableCircuitDepthRefutation.Gate.sites N)) L ↔
      OpenIntegrableCircuitDepthRefutation.RunsIn N w L := by
  have site_at (i : ℕ) :
      (w.map (OpenIntegrableCircuitDepthRefutation.Gate.sites N)).getD i {1} =
        OpenIntegrableCircuitDepthRefutation.Gate.sites N (w.getD i .K1) :=
    List.getD_map (l := w) (d := OpenIntegrableCircuitDepthRefutation.Gate.K1)
      (OpenIntegrableCircuitDepthRefutation.Gate.sites N)
  simp only [garciaFernandezOpenCircuitRunsIn, OpenIntegrableCircuitDepthRefutation.RunsIn,
    List.length_map, site_at]

private theorem depth_eq (N : ℕ) (S : Finset ℕ) :
    garciaFernandezOpenCircuitDepth (garciaFernandezOpenCircuit N S) =
      OpenIntegrableCircuitDepthRefutation.depth N
        (OpenIntegrableCircuitDepthRefutation.circuit N S) := by
  simp only [garciaFernandezOpenCircuitDepth, OpenIntegrableCircuitDepthRefutation.depth,
    ← circuit_sites, runsIn_sites]

private theorem minDepth_eq (N k : ℕ) :
    garciaFernandezOpenCircuitMinDepth N k =
      OpenIntegrableCircuitDepthRefutation.minDepth N k := by
  simp only [garciaFernandezOpenCircuitMinDepth,
    OpenIntegrableCircuitDepthRefutation.minDepth, depth_eq]

private theorem neither_formula_holds :
    ¬ (garciaFernandezOpenCircuitConjectureOne ∨
      garciaFernandezOpenCircuitConjectureTwo) := by
  intro h
  apply OpenIntegrableCircuitDepthRefutation.result
  rcases h with hOdd | hEven
  · left
    intro N k hParity hk hBound
    rw [← minDepth_eq]
    exact hOdd N k hParity hk hBound
  · right
    intro N k hParity hk hBound
    rw [← minDepth_eq]
    exact hEven N k hParity hk hBound

theorem wishpool_disproof : ¬ wishpool_target_prop :=
  fun h => neither_formula_holds (Or.inl h.1)
