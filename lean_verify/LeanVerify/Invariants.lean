import LeanVerify.Transitions
namespace LeanVerify
def jaguar_jungle_routerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jaguar_jungle_routerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
