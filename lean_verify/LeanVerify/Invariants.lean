import LeanVerify.Transitions
namespace LeanVerify
def andorra_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= andorra_sovereign_aiQuotaCap
end LeanVerify
