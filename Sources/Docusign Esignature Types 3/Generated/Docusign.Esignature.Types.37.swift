import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceUserAuthorization: Hashable, Sendable, JSON.Coded {
        @Named("canDelete")
        public var canDelete: String?
        @Named("canMove")
        public var canMove: String?
        @Named("canTransact")
        public var canTransact: String?
        @Named("canView")
        public var canView: String?
        public var created: String?
        @Named("createdById")
        public var createdById: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var modified: String?
        @Named("modifiedById")
        public var modifiedById: String?
        @Named("workspaceUserId")
        public var workspaceUserId: String?
        @Named("workspaceUserInformation")
        public var workspaceUserInformation: Docusign.Esignature.WorkspaceUser?

        public init(
            canDelete: String? = nil,
            canMove: String? = nil,
            canTransact: String? = nil,
            canView: String? = nil,
            created: String? = nil,
            createdById: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            modified: String? = nil,
            modifiedById: String? = nil,
            workspaceUserId: String? = nil,
            workspaceUserInformation: Docusign.Esignature.WorkspaceUser? = nil
        ) {
            self.canDelete = canDelete
            self.canMove = canMove
            self.canTransact = canTransact
            self.canView = canView
            self.created = created
            self.createdById = createdById
            self.errorDetails = errorDetails
            self.modified = modified
            self.modifiedById = modifiedById
            self.workspaceUserId = workspaceUserId
            self.workspaceUserInformation = workspaceUserInformation
        }
    }
}
