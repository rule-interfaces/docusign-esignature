import Coder_Macros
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
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingPayments: BillingPayments.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.BillingPayments.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPaymentsResponse
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.BillingPayments.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPaymentResponse
            func get(accountId: String, paymentId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPaymentItem
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPayments: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BillingPayments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_payments"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.BillingPayments.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPayments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "billing_payments"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BillingPayments.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPayments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_payments"
        \.paymentId
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPayments {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BillingPayments.Request {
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

extension DocusignEsignatureContracts1.Accounts.BillingPayments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("paymentAmount")
        public var paymentAmount: String?

        public init(paymentAmount: String? = nil) {
            self.paymentAmount = paymentAmount
        }
    }
}
