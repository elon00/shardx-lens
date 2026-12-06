import LeanVerify.Transitions
namespace LeanVerify
def shardx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shardx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
