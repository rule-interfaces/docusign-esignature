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
    public struct BillingInvoices: BillingInvoices.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.BillingInvoices.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingInvoicesResponse
            func get(accountId: String, invoiceId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingInvoice
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingInvoices: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BillingInvoices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_invoices"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.BillingInvoices.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingInvoices.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_invoices"
        \.invoiceId
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingInvoices {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BillingInvoices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fromDate: String?
        public var toDate: String?

        public init(fromDate: String? = nil, toDate: String? = nil) {
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}
