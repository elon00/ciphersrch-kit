import LeanVerify.Correctness
namespace LeanVerify
def ciphersrch_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ciphersrch_kitMint ciphersrch_kitInit 2 (2 * ciphersrch_kitUnitCostWei)).isSome = true := by decide
example : ciphersrch_kitMint { ciphersrch_kitInit with locked := 2 } 1 ciphersrch_kitUnitCostWei = none := by decide
example : ciphersrch_kitAcceptOwner ciphersrch_kitInit 0 = none := by decide
end LeanVerify
