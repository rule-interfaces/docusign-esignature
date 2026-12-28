import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlanUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountPaymentMethod")
        public var accountPaymentMethod: String?
        @Named("billingPlanPreview")
        public var billingPlanPreview: Docusign.Esignature.BillingPlanPreview?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("includedSeats")
        public var includedSeats: String?
        @Named("paymentCycle")
        public var paymentCycle: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("planId")
        public var planId: String?
        @Named("planName")
        public var planName: String?

        public init(
            accountPaymentMethod: String? = nil,
            billingPlanPreview: Docusign.Esignature.BillingPlanPreview? = nil,
            currencyCode: String? = nil,
            includedSeats: String? = nil,
            paymentCycle: String? = nil,
            paymentMethod: String? = nil,
            planId: String? = nil,
            planName: String? = nil
        ) {
            self.accountPaymentMethod = accountPaymentMethod
            self.billingPlanPreview = billingPlanPreview
            self.currencyCode = currencyCode
            self.includedSeats = includedSeats
            self.paymentCycle = paymentCycle
            self.paymentMethod = paymentMethod
            self.planId = planId
            self.planName = planName
        }
    }
}
