import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentGatewayAccountsInfo: Hashable, Sendable, JSON.Coded {
        @Named("paymentGatewayAccounts")
        public var paymentGatewayAccounts: [Docusign.Esignature.PaymentGatewayAccount]?

        public init(paymentGatewayAccounts: [Docusign.Esignature.PaymentGatewayAccount]? = nil) {
            self.paymentGatewayAccounts = paymentGatewayAccounts
        }
    }
}
