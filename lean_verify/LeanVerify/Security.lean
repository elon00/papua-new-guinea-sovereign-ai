import LeanVerify.Invariants
namespace LeanVerify
theorem papua_new_guinea_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : papua_new_guinea_sovereign_aiExecute st n c sig = none := by
  simp [papua_new_guinea_sovereign_aiExecute, hP]

theorem papua_new_guinea_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    papua_new_guinea_sovereign_aiExecute st n c false = none := by
  simp [papua_new_guinea_sovereign_aiExecute]

theorem papua_new_guinea_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : papua_new_guinea_sovereign_aiExecute st n c sig = none := by
  unfold papua_new_guinea_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
