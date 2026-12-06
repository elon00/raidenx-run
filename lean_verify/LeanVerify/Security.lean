import LeanVerify.Invariants
namespace LeanVerify
theorem raidenx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raidenx_runMint st amt val = none := by
  simp [raidenx_runMint, hLock]

theorem raidenx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raidenx_runUnitCostWei) : raidenx_runMint st amt val = none := by
  unfold raidenx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem raidenx_run_zero_owner_rejected (st : ContractState) :
    raidenx_runAcceptOwner st 0 = none := by
  simp [raidenx_runAcceptOwner]
end LeanVerify
