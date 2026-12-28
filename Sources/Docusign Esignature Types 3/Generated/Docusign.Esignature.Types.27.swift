import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Workspace: Hashable, Sendable, JSON.Coded {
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
