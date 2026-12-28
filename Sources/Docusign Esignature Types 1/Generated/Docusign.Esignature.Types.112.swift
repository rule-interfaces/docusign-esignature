import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizationCreateRequestWithId: Hashable, Sendable, JSON.Coded {
        @Named("agentUser")
        public var agentUser: Docusign.Esignature.AuthorizationUser?
        @Named("authorizationId")
        public var authorizationId: String?
        @Named("endDate")
        public var endDate: String?
        public var permission: String?
        @Named("startDate")
        public var startDate: String?
        @Named("taskSource")
        public var taskSource: String?
        @Named("taskType")
        public var taskType: String?

        public init(
            agentUser: Docusign.Esignature.AuthorizationUser? = nil,
            authorizationId: String? = nil,
            endDate: String? = nil,
            permission: String? = nil,
            startDate: String? = nil,
            taskSource: String? = nil,
            taskType: String? = nil
        ) {
            self.agentUser = agentUser
            self.authorizationId = authorizationId
            self.endDate = endDate
            self.permission = permission
            self.startDate = startDate
            self.taskSource = taskSource
            self.taskType = taskType
        }
    }
}
