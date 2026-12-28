public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2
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

extension DocusignEsignatureContracts2.Accounts.Templates.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var pageImage: DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.PageImage { get }
            var tabs: DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Tabs { get }
            func list(
                accountId: String,
                templateId: String,
                documentId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PageImages
            func delete(
                accountId: String,
                templateId: String,
                documentId: String,
                pageNumber: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request.Delete
            ) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.List: HTTP.Operation {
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
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "pages"
        \.pageNumber
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var dpi: String?
        public var maxHeight: String?
        public var maxWidth: String?
        public var nocache: String?
        public var showChanges: String?
        public var startPosition: String?

        public init(count: String? = nil, dpi: String? = nil, maxHeight: String? = nil, maxWidth: String? = nil, nocache: String? = nil, showChanges: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.dpi = dpi
            self.maxHeight = maxHeight
            self.maxWidth = maxWidth
            self.nocache = nocache
            self.showChanges = showChanges
            self.startPosition = startPosition
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var password: String?
        public var rotate: String?

        public init(password: String? = nil, rotate: String? = nil) {
            self.password = password
            self.rotate = rotate
        }
    }
}
