import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DocGenFormFields: DocGenFormFields.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocGenFormFieldResponse
            func update(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocGenFormFieldResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "docGenFormFields"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "docGenFormFields"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var updateDocgenFormfieldsOnly: String?

        public init(updateDocgenFormfieldsOnly: String? = nil) {
            self.updateDocgenFormfieldsOnly = updateDocgenFormfieldsOnly
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("docGenFormFields")
        public var docGenFormFields: [Docusign.Esignature.DocGenFormFields]?

        public init(docGenFormFields: [Docusign.Esignature.DocGenFormFields]? = nil) {
            self.docGenFormFields = docGenFormFields
        }
    }
}
