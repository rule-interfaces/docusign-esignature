import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceUser: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountName")
        public var accountName: String?
        @Named("activeSince")
        public var activeSince: String?
        public var created: String?
        @Named("createdById")
        public var createdById: String?
        public var email: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("invitationEmailBlurb")
        public var invitationEmailBlurb: String?
        @Named("invitationEmailSubject")
        public var invitationEmailSubject: String?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedById")
        public var lastModifiedById: String?
        public var status: String?
        public var type: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?
        @Named("workspaceId")
        public var workspaceId: String?
        @Named("workspaceUserBaseUrl")
        public var workspaceUserBaseUrl: String?
        @Named("workspaceUserId")
        public var workspaceUserId: String?
        @Named("workspaceUserUri")
        public var workspaceUserUri: String?

        public init(
            accountId: String? = nil,
            accountName: String? = nil,
            activeSince: String? = nil,
            created: String? = nil,
            createdById: String? = nil,
            email: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            invitationEmailBlurb: String? = nil,
            invitationEmailSubject: String? = nil,
            lastModified: String? = nil,
            lastModifiedById: String? = nil,
            status: String? = nil,
            type: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            workspaceId: String? = nil,
            workspaceUserBaseUrl: String? = nil,
            workspaceUserId: String? = nil,
            workspaceUserUri: String? = nil
        ) {
            self.accountId = accountId
            self.accountName = accountName
            self.activeSince = activeSince
            self.created = created
            self.createdById = createdById
            self.email = email
            self.errorDetails = errorDetails
            self.invitationEmailBlurb = invitationEmailBlurb
            self.invitationEmailSubject = invitationEmailSubject
            self.lastModified = lastModified
            self.lastModifiedById = lastModifiedById
            self.status = status
            self.type = type
            self.userId = userId
            self.userName = userName
            self.workspaceId = workspaceId
            self.workspaceUserBaseUrl = workspaceUserBaseUrl
            self.workspaceUserId = workspaceUserId
            self.workspaceUserUri = workspaceUserUri
        }
    }
}
