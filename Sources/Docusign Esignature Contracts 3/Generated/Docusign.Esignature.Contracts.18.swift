public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var pages: DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Pages { get }
            func create(accountId: String, workspaceId: String, folderId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceItem
            func get(
                accountId: String,
                workspaceId: String,
                folderId: String,
                fileId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure)
            func update(accountId: String, workspaceId: String, folderId: String, fileId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceItem
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
        "folders"
        \.folderId
        "files"
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Get: HTTP.Acknowledged {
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
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
        "folders"
        \.folderId
        "files"
        \.fileId
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Folders.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var isDownload: String?
        public var pdfVersion: String?

        public init(isDownload: String? = nil, pdfVersion: String? = nil) {
            self.isDownload = isDownload
            self.pdfVersion = pdfVersion
        }
    }
}
