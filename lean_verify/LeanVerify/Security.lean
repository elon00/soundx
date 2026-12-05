import LeanVerify.Invariants
namespace LeanVerify
theorem soundx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : soundxMint st amt val = none := by
  simp [soundxMint, hLock]

theorem soundx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * soundxUnitCostWei) : soundxMint st amt val = none := by
  unfold soundxMint
  simp [Nat.not_le_of_lt hUnder]

theorem soundx_zero_owner_rejected (st : ContractState) :
    soundxAcceptOwner st 0 = none := by
  simp [soundxAcceptOwner]
end LeanVerify
