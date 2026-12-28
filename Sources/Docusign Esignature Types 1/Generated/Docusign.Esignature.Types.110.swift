import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationUser: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var email: String?
        public var name: String?
        @Named("userId")
        public var userId: String?

        public init(accountId: String? = nil, email: String? = nil, name: String? = nil, userId: String? = nil) {
            self.accountId = accountId
            self.email = email
            self.name = name
            self.userId = userId
        }
    }
}
