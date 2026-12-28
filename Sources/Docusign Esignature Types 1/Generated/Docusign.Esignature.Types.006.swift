import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPaymentResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingPayments")
        public var billingPayments: [Docusign.Esignature.BillingPayment]?

        public init(billingPayments: [Docusign.Esignature.BillingPayment]? = nil) {
            self.billingPayments = billingPayments
        }
    }
}
