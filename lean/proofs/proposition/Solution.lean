import Target

/-! Counterexample to Conjecture 2 (N = 8, k = 2), so the conjunction fails. For S = {3, 6} the
gate list in time order is {8}, {7, 8}, {5, 6}, {4, 5}, {2, 3}, {1, 2}, {1}, {3, 4}, {6, 7}, and
the layers 0, 1, 0, 1, 0, 1, 2, 2, 2 keep every pair of gates that share a site in time order.
So the minimum depth for N = 8 and k = 2 is at most 3, while Conjecture 2 gives (8 + 4)/2 - 2 = 4.
Adapted from D5/S3/Quantum/Dynamics/OpenIntegrableCircuitDepthRefutation.lean in
the-omega-institute/trureturing at 2882afff (Apache License 2.0). -/

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  rintro ⟨_, h⟩
  have runs8 : garciaFernandezOpenCircuitRunsIn (garciaFernandezOpenCircuit 8 {3, 6}) 3 :=
    ⟨fun i => [0, 1, 0, 1, 0, 1, 2, 2, 2].getD i 0, by decide, by decide⟩
  have min8 : garciaFernandezOpenCircuitMinDepth 8 2 ≤ 3 :=
    le_trans (Nat.sInf_le ⟨{3, 6}, by decide, by decide, rfl⟩) (Nat.sInf_le runs8)
  have h8 := h 8 2 ⟨4, rfl⟩ (by omega) (by omega)
  omega
