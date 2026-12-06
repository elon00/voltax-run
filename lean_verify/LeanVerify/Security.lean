import LeanVerify.Invariants
namespace LeanVerify
theorem voltax_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : voltax_runMint st amt val = none := by
  simp [voltax_runMint, hLock]

theorem voltax_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * voltax_runUnitCostWei) : voltax_runMint st amt val = none := by
  unfold voltax_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem voltax_run_zero_owner_rejected (st : ContractState) :
    voltax_runAcceptOwner st 0 = none := by
  simp [voltax_runAcceptOwner]
end LeanVerify
