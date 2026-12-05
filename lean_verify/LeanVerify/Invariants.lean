import LeanVerify.Transitions
namespace LeanVerify
def bch_micropay_streaming_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_micropay_streaming_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
