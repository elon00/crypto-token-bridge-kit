import LeanVerify.Correctness
namespace LeanVerify
def crypto_token_bridge_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crypto_token_bridge_kitMint crypto_token_bridge_kitInit 2 (2 * crypto_token_bridge_kitUnitCostWei)).isSome = true := by decide
example : crypto_token_bridge_kitMint { crypto_token_bridge_kitInit with locked := 2 } 1 crypto_token_bridge_kitUnitCostWei = none := by decide
example : crypto_token_bridge_kitAcceptOwner crypto_token_bridge_kitInit 0 = none := by decide
end LeanVerify
