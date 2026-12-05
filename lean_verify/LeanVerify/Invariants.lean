import LeanVerify.Transitions
namespace LeanVerify
def crypto_token_bridge_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crypto_token_bridge_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
