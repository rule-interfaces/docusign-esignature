import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPayment: Hashable, Sendable, JSON.Coded {
        public var amount: String?
        @Named("invoiceId")
        public var invoiceId: String?
        @Named("paymentId")
        public var paymentId: String?

        public init(amount: String? = nil, invoiceId: String? = nil, paymentId: String? = nil) {
            self.amount = amount
            self.invoiceId = invoiceId
            self.paymentId = paymentId
        }
    }
}
