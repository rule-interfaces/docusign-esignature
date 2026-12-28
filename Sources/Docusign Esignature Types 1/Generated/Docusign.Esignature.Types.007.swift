import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPaymentItem: Hashable, Sendable, JSON.Coded {
        public var amount: String?
        public var description: String?
        @Named("paymentDate")
        public var paymentDate: String?
        @Named("paymentId")
        public var paymentId: String?
        @Named("paymentNumber")
        public var paymentNumber: String?

        public init(amount: String? = nil, description: String? = nil, paymentDate: String? = nil, paymentId: String? = nil, paymentNumber: String? = nil) {
            self.amount = amount
            self.description = description
            self.paymentDate = paymentDate
            self.paymentId = paymentId
            self.paymentNumber = paymentNumber
        }
    }
}
