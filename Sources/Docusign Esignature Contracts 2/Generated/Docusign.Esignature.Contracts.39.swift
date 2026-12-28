import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DocumentVisibility: DocumentVisibility.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, templateId: String, recipientId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentVisibilityList
            func update(
                accountId: String,
                templateId: String,
                recipientId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request.UpdateAccountIdTemplateIdRecipientId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentVisibilityList
            func update(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request.UpdateAccountIdTemplateIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentVisibilityList
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients"
        \.recipientId
        "document_visibility"
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.UpdateAccountIdTemplateIdRecipientId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients"
        \.recipientId
        "document_visibility"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request.UpdateAccountIdTemplateIdRecipientId.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.UpdateAccountIdTemplateIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "recipients/document_visibility"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request.UpdateAccountIdTemplateIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdTemplateIdRecipientId: Hashable, Sendable, JSON.Coded {
        @Named("documentVisibility")
        public var documentVisibility: [Docusign.Esignature.DocumentVisibility]?

        public init(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) {
            self.documentVisibility = documentVisibility
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Recipients.DocumentVisibility.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdTemplateIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("documentVisibility")
        public var documentVisibility: [Docusign.Esignature.DocumentVisibility]?

        public init(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) {
            self.documentVisibility = documentVisibility
        }
    }
}
