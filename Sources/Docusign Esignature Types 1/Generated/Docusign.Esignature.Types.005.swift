import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPaymentsResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingPayments")
        public var billingPayments: [Docusign.Esignature.BillingPaymentItem]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?

        public init(billingPayments: [Docusign.Esignature.BillingPaymentItem]? = nil, nextUri: String? = nil, previousUri: String? = nil) {
            self.billingPayments = billingPayments
            self.nextUri = nextUri
            self.previousUri = previousUri
        }
    }
}
