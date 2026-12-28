public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingInvoicesPastDue: BillingInvoicesPastDue.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingInvoicesSummary
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingInvoicesPastDue: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BillingInvoicesPastDue.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_invoices_past_due"
    }
}
