import LeanVerify.Transitions
namespace LeanVerify
def papua_new_guinea_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= papua_new_guinea_sovereign_aiQuotaCap
end LeanVerify
