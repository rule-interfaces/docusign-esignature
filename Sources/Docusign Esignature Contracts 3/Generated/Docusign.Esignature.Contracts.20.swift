import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts3.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workspaces: Workspaces.Interface, Sendable {
        public protocol Interface {
            var folders: DocusignEsignatureContracts3.Accounts.Workspaces.Folders { get }
            func list(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.WorkspaceList
            func create(accountId: String, _ request: DocusignEsignatureContracts3.Accounts.Workspaces.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workspace
            func get(accountId: String, workspaceId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workspace
            func update(
                accountId: String,
                workspaceId: String,
                _ request: DocusignEsignatureContracts3.Accounts.Workspaces.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workspace
            func delete(accountId: String, workspaceId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Workspace
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Workspaces.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Workspaces.Request.Create.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Workspaces.Request.Update.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "workspaces"
        \.workspaceId
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("billableAccountId")
        public var billableAccountId: String?
        @Named("callerInformation")
        public var callerInformation: Docusign.Esignature.WorkspaceUser?
        public var created: String?
        @Named("createdByInformation")
        public var createdByInformation: Docusign.Esignature.WorkspaceUser?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedByInformation")
        public var lastModifiedByInformation: Docusign.Esignature.WorkspaceUser?
        public var settings: Docusign.Esignature.WorkspaceSettings?
        public var status: String?
        @Named("workspaceBaseUrl")
        public var workspaceBaseUrl: String?
        @Named("workspaceDescription")
        public var workspaceDescription: String?
        @Named("workspaceId")
        public var workspaceId: String?
        @Named("workspaceName")
        public var workspaceName: String?
        @Named("workspaceUri")
        public var workspaceUri: String?

        @inline(never)
        public init(
            billableAccountId: String? = nil,
            callerInformation: Docusign.Esignature.WorkspaceUser? = nil,
            created: String? = nil,
            createdByInformation: Docusign.Esignature.WorkspaceUser? = nil,
            lastModified: String? = nil,
            lastModifiedByInformation: Docusign.Esignature.WorkspaceUser? = nil,
            settings: Docusign.Esignature.WorkspaceSettings? = nil,
            status: String? = nil,
            workspaceBaseUrl: String? = nil,
            workspaceDescription: String? = nil,
            workspaceId: String? = nil,
            workspaceName: String? = nil,
            workspaceUri: String? = nil
        ) {
            self.billableAccountId = billableAccountId
            self.callerInformation = callerInformation
            self.created = created
            self.createdByInformation = createdByInformation
            self.lastModified = lastModified
            self.lastModifiedByInformation = lastModifiedByInformation
            self.settings = settings
            self.status = status
            self.workspaceBaseUrl = workspaceBaseUrl
            self.workspaceDescription = workspaceDescription
            self.workspaceId = workspaceId
            self.workspaceName = workspaceName
            self.workspaceUri = workspaceUri
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Workspaces.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("billableAccountId")
        public var billableAccountId: String?
        @Named("callerInformation")
        public var callerInformation: Docusign.Esignature.WorkspaceUser?
        public var created: String?
        @Named("createdByInformation")
        public var createdByInformation: Docusign.Esignature.WorkspaceUser?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedByInformation")
        public var lastModifiedByInformation: Docusign.Esignature.WorkspaceUser?
        public var settings: Docusign.Esignature.WorkspaceSettings?
        public var status: String?
        @Named("workspaceBaseUrl")
        public var workspaceBaseUrl: String?
        @Named("workspaceDescription")
        public var workspaceDescription: String?
        @Named("workspaceId")
        public var workspaceId: String?
        @Named("workspaceName")
        public var workspaceName: String?
        @Named("workspaceUri")
        public var workspaceUri: String?

        @inline(never)
        public init(
            billableAccountId: String? = nil,
            callerInformation: Docusign.Esignature.WorkspaceUser? = nil,
            created: String? = nil,
            createdByInformation: Docusign.Esignature.WorkspaceUser? = nil,
            lastModified: String? = nil,
            lastModifiedByInformation: Docusign.Esignature.WorkspaceUser? = nil,
            settings: Docusign.Esignature.WorkspaceSettings? = nil,
            status: String? = nil,
            workspaceBaseUrl: String? = nil,
            workspaceDescription: String? = nil,
            workspaceId: String? = nil,
            workspaceName: String? = nil,
            workspaceUri: String? = nil
        ) {
            self.billableAccountId = billableAccountId
            self.callerInformation = callerInformation
            self.created = created
            self.createdByInformation = createdByInformation
            self.lastModified = lastModified
            self.lastModifiedByInformation = lastModifiedByInformation
            self.settings = settings
            self.status = status
            self.workspaceBaseUrl = workspaceBaseUrl
            self.workspaceDescription = workspaceDescription
            self.workspaceId = workspaceId
            self.workspaceName = workspaceName
            self.workspaceUri = workspaceUri
        }
    }
}
