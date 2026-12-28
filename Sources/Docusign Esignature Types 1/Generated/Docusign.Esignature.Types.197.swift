import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DelegationInfo: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?
        @Named("userAuthorizationId")
        public var userAuthorizationId: String?
        @Named("userId")
        public var userId: String?

        public init(email: String? = nil, name: String? = nil, userAuthorizationId: String? = nil, userId: String? = nil) {
            self.email = email
            self.name = name
            self.userAuthorizationId = userAuthorizationId
            self.userId = userId
        }
    }
}
