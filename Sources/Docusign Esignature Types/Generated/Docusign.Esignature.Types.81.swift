import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlanResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingPlan")
        public var billingPlan: Docusign.Esignature.BillingPlan?
        @Named("successorPlans")
        public var successorPlans: [Docusign.Esignature.BillingPlan]?

        public init(billingPlan: Docusign.Esignature.BillingPlan? = nil, successorPlans: [Docusign.Esignature.BillingPlan]? = nil) {
            self.billingPlan = billingPlan
            self.successorPlans = successorPlans
        }
    }
}
