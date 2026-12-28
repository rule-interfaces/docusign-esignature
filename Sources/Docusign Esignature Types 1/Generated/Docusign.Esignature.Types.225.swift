import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewUser: Hashable, Sendable, JSON.Coded {
        @Named("apiPassword")
        public var apiPassword: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        public var email: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("licenseStatus")
        public var licenseStatus: String?
        @Named("licenseType")
        public var licenseType: String?
        @Named("membershipId")
        public var membershipId: String?
        @Named("permissionProfileId")
        public var permissionProfileId: String?
        @Named("permissionProfileName")
        public var permissionProfileName: String?
        public var uri: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?
        @Named("userStatus")
        public var userStatus: String?

        public init(
            apiPassword: String? = nil,
            createdDateTime: String? = nil,
            email: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            licenseStatus: String? = nil,
            licenseType: String? = nil,
            membershipId: String? = nil,
            permissionProfileId: String? = nil,
            permissionProfileName: String? = nil,
            uri: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            userStatus: String? = nil
        ) {
            self.apiPassword = apiPassword
            self.createdDateTime = createdDateTime
            self.email = email
            self.errorDetails = errorDetails
            self.licenseStatus = licenseStatus
            self.licenseType = licenseType
            self.membershipId = membershipId
            self.permissionProfileId = permissionProfileId
            self.permissionProfileName = permissionProfileName
            self.uri = uri
            self.userId = userId
            self.userName = userName
            self.userStatus = userStatus
        }
    }
}
