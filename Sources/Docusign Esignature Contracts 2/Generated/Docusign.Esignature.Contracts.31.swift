public import Byte
public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PageImage: PageImage.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                templateId: String,
                documentId: String,
                pageNumber: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(
                accountId: String,
                templateId: String,
                documentId: String,
                pageNumber: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request.Update
            ) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "pages"
        \.pageNumber
        "page_image"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/png"))
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "png"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "pages"
        \.pageNumber
        "page_image"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var dpi: String?
        public var maxHeight: String?
        public var maxWidth: String?
        public var showChanges: String?

        public init(dpi: String? = nil, maxHeight: String? = nil, maxWidth: String? = nil, showChanges: String? = nil) {
            self.dpi = dpi
            self.maxHeight = maxHeight
            self.maxWidth = maxWidth
            self.showChanges = showChanges
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var rotate: String?

        public init(password: String? = nil, rotate: String? = nil) {
            self.password = password
            self.rotate = rotate
        }
    }
}
