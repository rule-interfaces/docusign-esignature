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

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pages: Pages.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                workspaceId: String,
                folderId: String,
                fileId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PageImages
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
        "folders"
        \.folderId
        "files"
        \.fileId
        "pages"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var dpi: String?
        public var maxHeight: String?
        public var maxWidth: String?
        public var startPosition: String?

        public init(count: String? = nil, dpi: String? = nil, maxHeight: String? = nil, maxWidth: String? = nil, startPosition: String? = nil) {
            self.count = count
            self.dpi = dpi
            self.maxHeight = maxHeight
            self.maxWidth = maxWidth
            self.startPosition = startPosition
        }
    }
}
