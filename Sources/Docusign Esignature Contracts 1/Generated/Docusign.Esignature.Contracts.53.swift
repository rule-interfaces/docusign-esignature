import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DocumentVisibility: DocumentVisibility.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, envelopeId: String, recipientId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentVisibilityList
            func update(
                accountId: String,
                envelopeId: String,
                recipientId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.Request.UpdateAccountIdEnvelopeIdRecipientId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentVisibilityList
            func update(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.Request.UpdateAccountIdEnvelopeIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentVisibilityList
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "document_visibility"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.UpdateAccountIdEnvelopeIdRecipientId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients"
        \.recipientId
        "document_visibility"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.Request.UpdateAccountIdEnvelopeIdRecipientId.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.UpdateAccountIdEnvelopeIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "recipients/document_visibility"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.Request.UpdateAccountIdEnvelopeIdRequest.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdEnvelopeIdRecipientId: Hashable, Sendable, JSON.Coded {
        @Named("documentVisibility")
        public var documentVisibility: [Docusign.Esignature.DocumentVisibility]?

        public init(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) {
            self.documentVisibility = documentVisibility
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.DocumentVisibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdEnvelopeIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("documentVisibility")
        public var documentVisibility: [Docusign.Esignature.DocumentVisibility]?

        public init(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) {
            self.documentVisibility = documentVisibility
        }
    }
}
