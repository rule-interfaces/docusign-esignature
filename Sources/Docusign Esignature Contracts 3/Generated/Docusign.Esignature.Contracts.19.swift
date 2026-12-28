public import Docusign_Esignature_Types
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

extension DocusignEsignatureContracts3.Accounts.Workspaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var files: DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files { get }
            func get(
                accountId: String,
                workspaceId: String,
                folderId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceFolderContents
            func delete(
                accountId: String,
                workspaceId: String,
                folderId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request.Delete
            ) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
        "folders"
        \.folderId
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
        "folders"
        \.folderId
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var includeFiles: String?
        public var includeSubFolders: String?
        public var includeThumbnails: String?
        public var includeUserDetail: String?
        public var startPosition: String?
        public var workspaceUserId: String?

        public init(
            count: String? = nil,
            includeFiles: String? = nil,
            includeSubFolders: String? = nil,
            includeThumbnails: String? = nil,
            includeUserDetail: String? = nil,
            startPosition: String? = nil,
            workspaceUserId: String? = nil
        ) {
            self.count = count
            self.includeFiles = includeFiles
            self.includeSubFolders = includeSubFolders
            self.includeThumbnails = includeThumbnails
            self.includeUserDetail = includeUserDetail
            self.startPosition = startPosition
            self.workspaceUserId = workspaceUserId
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var items: [Docusign.Esignature.WorkspaceItem]?

        public init(items: [Docusign.Esignature.WorkspaceItem]? = nil) {
            self.items = items
        }
    }
}
