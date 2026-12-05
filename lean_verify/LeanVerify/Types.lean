-- Grounded in crypto-token-bridge-kit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crypto_token_bridge_kitUnitCostWei : Nat := 1
def crypto_token_bridge_kitMaxCap : Nat := 10000
def crypto_token_bridge_kitDecimals : Nat := 9
inductive CryptoTokenBridgeKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
