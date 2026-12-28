import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BccEmailArchiveHistory: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        public var action: String?
        public var email: String?
        public var modified: String?
        @Named("modifiedBy")
        public var modifiedBy: Docusign.Esignature.UserInfo?
        public var status: String?

        public init(accountId: String? = nil, action: String? = nil, email: String? = nil, modified: String? = nil, modifiedBy: Docusign.Esignature.UserInfo? = nil, status: String? = nil) {
            self.accountId = accountId
            self.action = action
            self.email = email
            self.modified = modified
            self.modifiedBy = modifiedBy
            self.status = status
        }
    }
}
