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

extension DocusignEsignatureContracts2.Accounts.Templates.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, templateId: String, documentId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation
            func create(
                accountId: String,
                templateId: String,
                documentId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation
            func update(
                accountId: String,
                templateId: String,
                documentId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation
            func delete(
                accountId: String,
                templateId: String,
                documentId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "fields"
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "fields"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "fields"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "fields"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?

        public init(documentFields: [Docusign.Esignature.NameValue]? = nil) {
            self.documentFields = documentFields
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?

        public init(documentFields: [Docusign.Esignature.NameValue]? = nil) {
            self.documentFields = documentFields
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?

        public init(documentFields: [Docusign.Esignature.NameValue]? = nil) {
            self.documentFields = documentFields
        }
    }
}
