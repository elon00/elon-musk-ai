import LeanVerify.Correctness
namespace LeanVerify
def elon_musk_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elon_musk_aiMint elon_musk_aiInit 2 (2 * elon_musk_aiUnitCostWei)).isSome = true := by decide
example : elon_musk_aiMint { elon_musk_aiInit with locked := 2 } 1 elon_musk_aiUnitCostWei = none := by decide
example : elon_musk_aiAcceptOwner elon_musk_aiInit 0 = none := by decide
end LeanVerify
