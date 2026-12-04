import LeanVerify.Invariants
namespace LeanVerify
theorem bufferx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bufferxMint st amt val = none := by
  simp [bufferxMint, hLock]

theorem bufferx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bufferxUnitCostWei) : bufferxMint st amt val = none := by
  unfold bufferxMint
  simp [Nat.not_le_of_lt hUnder]

theorem bufferx_zero_owner_rejected (st : ContractState) :
    bufferxAcceptOwner st 0 = none := by
  simp [bufferxAcceptOwner]
end LeanVerify
