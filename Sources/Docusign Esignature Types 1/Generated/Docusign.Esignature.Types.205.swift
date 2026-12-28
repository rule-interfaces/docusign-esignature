import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUserInfo: Hashable, Sendable, JSON.Coded {
        @Named("activationAccessCode")
        public var activationAccessCode: String?
        public var email: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("loginStatus")
        public var loginStatus: String?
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
            activationAccessCode: String? = nil,
            email: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            loginStatus: String? = nil,
            sendActivationEmail: String? = nil,
            uri: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            userStatus: String? = nil,
            userType: String? = nil
        ) {
            self.activationAccessCode = activationAccessCode
            self.email = email
            self.errorDetails = errorDetails
            self.loginStatus = loginStatus
            self.sendActivationEmail = sendActivationEmail
            self.uri = uri
            self.userId = userId
            self.userName = userName
            self.userStatus = userStatus
            self.userType = userType
        }
    }
}
