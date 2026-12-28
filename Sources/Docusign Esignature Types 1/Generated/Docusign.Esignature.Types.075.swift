import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BccEmailArchive: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("bccEmailArchiveId")
        public var bccEmailArchiveId: String?
        public var created: String?
        @Named("createdBy")
        public var createdBy: Docusign.Esignature.UserInfo?
        public var email: String?
        @Named("emailNotificationId")
        public var emailNotificationId: String?
        public var modified: String?
        @Named("modifiedBy")
        public var modifiedBy: Docusign.Esignature.UserInfo?
        public var status: String?
        public var uri: String?

        @inline(never)
        public init(
            accountId: String? = nil,
            bccEmailArchiveId: String? = nil,
            created: String? = nil,
            createdBy: Docusign.Esignature.UserInfo? = nil,
            email: String? = nil,
            emailNotificationId: String? = nil,
            modified: String? = nil,
            modifiedBy: Docusign.Esignature.UserInfo? = nil,
            status: String? = nil,
            uri: String? = nil
        ) {
            self.accountId = accountId
            self.bccEmailArchiveId = bccEmailArchiveId
            self.created = created
            self.createdBy = createdBy
            self.email = email
            self.emailNotificationId = emailNotificationId
            self.modified = modified
            self.modifiedBy = modifiedBy
            self.status = status
            self.uri = uri
        }
    }
}
