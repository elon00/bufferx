import LeanVerify.Correctness
namespace LeanVerify
def bufferxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bufferxMint bufferxInit 2 (2 * bufferxUnitCostWei)).isSome = true := by decide
example : bufferxMint { bufferxInit with locked := 2 } 1 bufferxUnitCostWei = none := by decide
example : bufferxAcceptOwner bufferxInit 0 = none := by decide
end LeanVerify
