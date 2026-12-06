import LeanVerify.Transitions
namespace LeanVerify
def haiti_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= haiti_sovereign_aiQuotaCap
end LeanVerify
