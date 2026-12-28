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
import JSON

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            var pageImage: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage { get }
            var tabs: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Tabs { get }
            func list(
                accountId: String,
                envelopeId: String,
                documentId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PageImages
            func delete(accountId: String, envelopeId: String, documentId: String, pageNumber: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "pages"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "documents"
        \.documentId
        "pages"
        \.pageNumber
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Request {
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
