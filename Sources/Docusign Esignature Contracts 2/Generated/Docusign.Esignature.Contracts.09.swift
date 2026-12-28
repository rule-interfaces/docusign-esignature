public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts2.Accounts.Powerforms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FormData: FormData.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                powerFormId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Powerforms.FormData.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerFormsFormDataResponse
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.FormData: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Powerforms.FormData.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "powerforms"
        \.powerFormId
        "form_data"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Powerforms.FormData.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.FormData {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.FormData.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var dataLayout: String?
        public var fromDate: String?
        public var toDate: String?

        public init(dataLayout: String? = nil, fromDate: String? = nil, toDate: String? = nil) {
            self.dataLayout = dataLayout
            self.fromDate = fromDate
            self.toDate = toDate
        }
    }
}
