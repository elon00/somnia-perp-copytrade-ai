import LeanVerify.Transitions
namespace LeanVerify
def somnia_perp_copytrade_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_perp_copytrade_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
