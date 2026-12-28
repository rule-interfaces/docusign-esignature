import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopesShareRequest: Hashable, Sendable, JSON.Coded {
        @Named("agentUser")
        public var agentUser: Docusign.Esignature.AuthorizationUser?
        @Named("customMessage")
        public var customMessage: String?
        public var permission: String?

        public init(agentUser: Docusign.Esignature.AuthorizationUser? = nil, customMessage: String? = nil, permission: String? = nil) {
            self.agentUser = agentUser
            self.customMessage = customMessage
            self.permission = permission
        }
    }
}
