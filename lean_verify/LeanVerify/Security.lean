import LeanVerify.Invariants
namespace LeanVerify
theorem passporttrust_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : passporttrust_aiExecute st n c sig = none := by
  simp [passporttrust_aiExecute, hP]

theorem passporttrust_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    passporttrust_aiExecute st n c false = none := by
  simp [passporttrust_aiExecute]

theorem passporttrust_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : passporttrust_aiExecute st n c sig = none := by
  unfold passporttrust_aiExecute
  rw [hSeen]
  simp
end LeanVerify
