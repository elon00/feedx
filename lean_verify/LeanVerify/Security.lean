import LeanVerify.Invariants
namespace LeanVerify
theorem feedx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : feedxMint st amt val = none := by
  simp [feedxMint, hLock]

theorem feedx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * feedxUnitCostWei) : feedxMint st amt val = none := by
  unfold feedxMint
  simp [Nat.not_le_of_lt hUnder]

theorem feedx_zero_owner_rejected (st : ContractState) :
    feedxAcceptOwner st 0 = none := by
  simp [feedxAcceptOwner]
end LeanVerify
