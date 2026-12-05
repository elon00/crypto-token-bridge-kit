import LeanVerify.Invariants
namespace LeanVerify
theorem crypto_token_bridge_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crypto_token_bridge_kitMint st amt val = none := by
  simp [crypto_token_bridge_kitMint, hLock]

theorem crypto_token_bridge_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crypto_token_bridge_kitUnitCostWei) : crypto_token_bridge_kitMint st amt val = none := by
  unfold crypto_token_bridge_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem crypto_token_bridge_kit_zero_owner_rejected (st : ContractState) :
    crypto_token_bridge_kitAcceptOwner st 0 = none := by
  simp [crypto_token_bridge_kitAcceptOwner]
end LeanVerify
