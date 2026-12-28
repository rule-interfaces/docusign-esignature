import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectUserInfo: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("isIncluded")
        public var isIncluded: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?

        public init(email: String? = nil, isIncluded: String? = nil, userId: String? = nil, userName: String? = nil) {
            self.email = email
            self.isIncluded = isIncluded
            self.userId = userId
            self.userName = userName
        }
    }
}
