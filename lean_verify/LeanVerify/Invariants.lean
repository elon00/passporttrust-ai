import LeanVerify.Transitions
namespace LeanVerify
def passporttrust_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= passporttrust_aiQuotaCap
end LeanVerify
