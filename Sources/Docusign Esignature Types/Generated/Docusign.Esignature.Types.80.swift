import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlansResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingPlans")
        public var billingPlans: [Docusign.Esignature.BillingPlan]?

        public init(billingPlans: [Docusign.Esignature.BillingPlan]? = nil) {
            self.billingPlans = billingPlans
        }
    }
}
