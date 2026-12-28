import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureUser: Hashable, Sendable, JSON.Coded {
        @Named("isDefault")
        public var isDefault: String?
        public var rights: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?

        public init(isDefault: String? = nil, rights: String? = nil, userId: String? = nil, userName: String? = nil) {
            self.isDefault = isDefault
            self.rights = rights
            self.userId = userId
            self.userName = userName
        }
    }
}
