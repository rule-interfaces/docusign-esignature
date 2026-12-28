import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                envelopeId: String,
                documentId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateInformation
            func create(
                accountId: String,
                envelopeId: String,
                documentId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.CreateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentTemplateList
            func delete(accountId: String, envelopeId: String, documentId: String, templateId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "templates"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "templates"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.CreateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "templates"
        \.templateId
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var preserveTemplateRecipient: String?

        public init(preserveTemplateRecipient: String? = nil) {
            self.preserveTemplateRecipient = preserveTemplateRecipient
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("documentTemplates")
        public var documentTemplates: [Docusign.Esignature.DocumentTemplate]?

        public init(documentTemplates: [Docusign.Esignature.DocumentTemplate]? = nil) {
            self.documentTemplates = documentTemplates
        }
    }
}
