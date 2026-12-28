import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInfo: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountName")
        public var accountName: String?
        @Named("activationAccessCode")
        public var activationAccessCode: String?
        public var email: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("ipAddress")
        public var ipAddress: String?
        @Named("loginStatus")
        public var loginStatus: String?
        @Named("membershipId")
        public var membershipId: String?
        @Named("sendActivationEmail")
        public var sendActivationEmail: String?
        public var uri: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?
        @Named("userStatus")
        public var userStatus: String?
        @Named("userType")
        public var userType: String?

        public init(
            accountId: String? = nil,
            accountName: String? = nil,
            activationAccessCode: String? = nil,
            email: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            ipAddress: String? = nil,
            loginStatus: String? = nil,
            membershipId: String? = nil,
            sendActivationEmail: String? = nil,
            uri: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            userStatus: String? = nil,
            userType: String? = nil
        ) {
            self.accountId = accountId
            self.accountName = accountName
            self.activationAccessCode = activationAccessCode
            self.email = email
            self.errorDetails = errorDetails
            self.ipAddress = ipAddress
            self.loginStatus = loginStatus
            self.membershipId = membershipId
            self.sendActivationEmail = sendActivationEmail
            self.uri = uri
            self.userId = userId
            self.userName = userName
            self.userStatus = userStatus
            self.userType = userType
        }
    }
}
