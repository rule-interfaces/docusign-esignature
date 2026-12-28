import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientViewRequest: Hashable, Sendable, JSON.Coded {
        @Named("assertionId")
        public var assertionId: String?
        @Named("authenticationInstant")
        public var authenticationInstant: String?
        @Named("authenticationMethod")
        public var authenticationMethod: String?
        @Named("clientURLs")
        public var clientUrls: Docusign.Esignature.RecipientTokenClientURLs?
        @Named("clientUserId")
        public var clientUserId: String?
        @Named("displayFormat")
        public var displayFormat: String?
        public var email: String?
        @Named("frameAncestors")
        public var frameAncestors: [String]?
        @Named("messageOrigins")
        public var messageOrigins: [String]?
        @Named("pingFrequency")
        public var pingFrequency: String?
        @Named("pingUrl")
        public var pingUrl: String?
        @Named("recipientId")
        public var recipientId: String?
        @Named("returnUrl")
        public var returnUrl: String?
        @Named("securityDomain")
        public var securityDomain: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?
        @Named("xFrameOptions")
        public var xFrameOptions: String?
        @Named("xFrameOptionsAllowFromUrl")
        public var xFrameOptionsAllowFromUrl: String?

        public init(
            assertionId: String? = nil,
            authenticationInstant: String? = nil,
            authenticationMethod: String? = nil,
            clientUrls: Docusign.Esignature.RecipientTokenClientURLs? = nil,
            clientUserId: String? = nil,
            displayFormat: String? = nil,
            email: String? = nil,
            frameAncestors: [String]? = nil,
            messageOrigins: [String]? = nil,
            pingFrequency: String? = nil,
            pingUrl: String? = nil,
            recipientId: String? = nil,
            returnUrl: String? = nil,
            securityDomain: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            xFrameOptions: String? = nil,
            xFrameOptionsAllowFromUrl: String? = nil
        ) {
            self.assertionId = assertionId
            self.authenticationInstant = authenticationInstant
            self.authenticationMethod = authenticationMethod
            self.clientUrls = clientUrls
            self.clientUserId = clientUserId
            self.displayFormat = displayFormat
            self.email = email
            self.frameAncestors = frameAncestors
            self.messageOrigins = messageOrigins
            self.pingFrequency = pingFrequency
            self.pingUrl = pingUrl
            self.recipientId = recipientId
            self.returnUrl = returnUrl
            self.securityDomain = securityDomain
            self.userId = userId
            self.userName = userName
            self.xFrameOptions = xFrameOptions
            self.xFrameOptionsAllowFromUrl = xFrameOptionsAllowFromUrl
        }
    }
}
