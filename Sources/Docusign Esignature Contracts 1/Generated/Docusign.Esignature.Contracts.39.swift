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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, envelopeId: String, documentId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields
            func create(
                accountId: String,
                envelopeId: String,
                documentId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields
            func update(
                accountId: String,
                envelopeId: String,
                documentId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields
            func delete(
                accountId: String,
                envelopeId: String,
                documentId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "fields"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "fields"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "fields"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "fields"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?

        public init(documentFields: [Docusign.Esignature.NameValue]? = nil) {
            self.documentFields = documentFields
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?

        public init(documentFields: [Docusign.Esignature.NameValue]? = nil) {
            self.documentFields = documentFields
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?

        public init(documentFields: [Docusign.Esignature.NameValue]? = nil) {
            self.documentFields = documentFields
        }
    }
}
