import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSignerValues: Hashable, Sendable, JSON.Coded {
        @Named("paymentOption")
        public var paymentOption: String?

        public init(paymentOption: String? = nil) {
            self.paymentOption = paymentOption
        }
    }
}
