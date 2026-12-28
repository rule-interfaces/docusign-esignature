public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingCharges: BillingCharges.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.BillingCharges.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingChargeResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingCharges: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BillingCharges.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_charges"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.BillingCharges.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingCharges {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BillingCharges.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeCharges: String?

        public init(includeCharges: String? = nil) {
            self.includeCharges = includeCharges
        }
    }
}
