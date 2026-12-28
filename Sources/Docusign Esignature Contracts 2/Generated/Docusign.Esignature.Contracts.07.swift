public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentGatewayAccounts: PaymentGatewayAccounts.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PaymentGatewayAccountsInfo
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.PaymentGatewayAccounts: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.PaymentGatewayAccounts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "payment_gateway_accounts"
    }
}
