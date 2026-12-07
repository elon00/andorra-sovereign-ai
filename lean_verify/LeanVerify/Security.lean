import LeanVerify.Invariants
namespace LeanVerify
theorem andorra_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : andorra_sovereign_aiExecute st n c sig = none := by
  simp [andorra_sovereign_aiExecute, hP]

theorem andorra_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    andorra_sovereign_aiExecute st n c false = none := by
  simp [andorra_sovereign_aiExecute]

theorem andorra_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : andorra_sovereign_aiExecute st n c sig = none := by
  unfold andorra_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
