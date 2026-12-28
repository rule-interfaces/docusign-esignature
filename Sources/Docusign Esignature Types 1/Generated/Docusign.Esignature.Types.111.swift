import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorization: Hashable, Sendable, JSON.Coded {
        @Named("agentUser")
        public var agentUser: Docusign.Esignature.AuthorizationUser?
        @Named("authorizationId")
        public var authorizationId: String?
        public var created: String?
        @Named("createdBy")
        public var createdBy: String?
        @Named("endDate")
        public var endDate: String?
        public var modified: String?
        @Named("modifiedBy")
        public var modifiedBy: String?
        public var permission: String?
        @Named("principalUser")
        public var principalUser: Docusign.Esignature.AuthorizationUser?
        @Named("startDate")
        public var startDate: String?
        @Named("taskSource")
        public var taskSource: String?
        @Named("taskType")
        public var taskType: String?

        public init(
            agentUser: Docusign.Esignature.AuthorizationUser? = nil,
            authorizationId: String? = nil,
            created: String? = nil,
            createdBy: String? = nil,
            endDate: String? = nil,
            modified: String? = nil,
            modifiedBy: String? = nil,
            permission: String? = nil,
            principalUser: Docusign.Esignature.AuthorizationUser? = nil,
            startDate: String? = nil,
            taskSource: String? = nil,
            taskType: String? = nil
        ) {
            self.agentUser = agentUser
            self.authorizationId = authorizationId
            self.created = created
            self.createdBy = createdBy
            self.endDate = endDate
            self.modified = modified
            self.modifiedBy = modifiedBy
            self.permission = permission
            self.principalUser = principalUser
            self.startDate = startDate
            self.taskSource = taskSource
            self.taskType = taskType
        }
    }
}
