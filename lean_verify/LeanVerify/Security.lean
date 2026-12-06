import LeanVerify.Invariants
namespace LeanVerify
theorem haiti_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : haiti_sovereign_aiExecute st n c sig = none := by
  simp [haiti_sovereign_aiExecute, hP]

theorem haiti_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    haiti_sovereign_aiExecute st n c false = none := by
  simp [haiti_sovereign_aiExecute]

theorem haiti_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : haiti_sovereign_aiExecute st n c sig = none := by
  unfold haiti_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
