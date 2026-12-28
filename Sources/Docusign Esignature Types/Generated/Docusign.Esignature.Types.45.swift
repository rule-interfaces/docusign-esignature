import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInformation: Hashable, Sendable, JSON.Coded {
        @Named("activationAccessCode")
        public var activationAccessCode: String?
        public var company: String?
        @Named("connectConfigurations")
        public var connectConfigurations: [Docusign.Esignature.ConnectUserObject]?
        @Named("countryCode")
        public var countryCode: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        @Named("customSettings")
        public var customSettings: [Docusign.Esignature.NameValue]?
        @Named("defaultAccountId")
        public var defaultAccountId: String?
        public var email: String?
        @Named("enableConnectForUser")
        public var enableConnectForUser: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("firstName")
        public var firstName: String?
        @Named("forgottenPasswordInfo")
        public var forgottenPasswordInfo: Docusign.Esignature.ForgottenPasswordInformation?
        @Named("groupList")
        public var groupList: [Docusign.Esignature.Group]?
        @Named("hasRemoteNotary")
        public var hasRemoteNotary: Bool?
        @Named("homeAddress")
        public var homeAddress: Docusign.Esignature.AddressInformation?
        @Named("initialsImageUri")
        public var initialsImageUri: String?
        @Named("isAdmin")
        public var isAdmin: String?
        @Named("isAlternateAdmin")
        public var isAlternateAdmin: String?
        @Named("isManagedByScim")
        public var isManagedByScim: String?
        @Named("isMembershipManagedByScim")
        public var isMembershipManagedByScim: String?
        @Named("isNAREnabled")
        public var isNarEnabled: String?
        @Named("jobTitle")
        public var jobTitle: String?
        @Named("lastLogin")
        public var lastLogin: String?
        @Named("lastName")
        public var lastName: String?
        @Named("licenseStatus")
        public var licenseStatus: String?
        @Named("licenseType")
        public var licenseType: String?
        @Named("loginStatus")
        public var loginStatus: String?
        @Named("middleName")
        public var middleName: String?
        public var password: String?
        @Named("passwordExpiration")
        public var passwordExpiration: String?
        @Named("permissionProfileId")
        public var permissionProfileId: String?
        @Named("permissionProfileName")
        public var permissionProfileName: String?
        @Named("profileImageUri")
        public var profileImageUri: String?
        @Named("sendActivationEmail")
        public var sendActivationEmail: String?
        @Named("sendActivationOnInvalidLogin")
        public var sendActivationOnInvalidLogin: String?
        @Named("signatureImageUri")
        public var signatureImageUri: String?
        public var subscribe: String?
        @Named("suffixName")
        public var suffixName: String?
        public var title: String?
        public var uri: String?
        @Named("userAddedToAccountDateTime")
        public var userAddedToAccountDateTime: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?
        @Named("userProfileLastModifiedDate")
        public var userProfileLastModifiedDate: String?
        @Named("userSettings")
        public var userSettings: Docusign.Esignature.Indirect<Docusign.Esignature.UserSettingsInformation>?
        @Named("userStatus")
        public var userStatus: String?
        @Named("userType")
        public var userType: String?
        @Named("workAddress")
        public var workAddress: Docusign.Esignature.AddressInformation?

        @inline(never)
        public init(
            activationAccessCode: String? = nil,
            company: String? = nil,
            connectConfigurations: [Docusign.Esignature.ConnectUserObject]? = nil,
            countryCode: String? = nil,
            createdDateTime: String? = nil,
            customSettings: [Docusign.Esignature.NameValue]? = nil,
            defaultAccountId: String? = nil,
            email: String? = nil,
            enableConnectForUser: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            firstName: String? = nil,
            forgottenPasswordInfo: Docusign.Esignature.ForgottenPasswordInformation? = nil,
            groupList: [Docusign.Esignature.Group]? = nil,
            hasRemoteNotary: Bool? = nil,
            homeAddress: Docusign.Esignature.AddressInformation? = nil,
            initialsImageUri: String? = nil,
            isAdmin: String? = nil,
            isAlternateAdmin: String? = nil,
            isManagedByScim: String? = nil,
            isMembershipManagedByScim: String? = nil,
            isNarEnabled: String? = nil,
            jobTitle: String? = nil,
            lastLogin: String? = nil,
            lastName: String? = nil,
            licenseStatus: String? = nil,
            licenseType: String? = nil,
            loginStatus: String? = nil,
            middleName: String? = nil,
            password: String? = nil,
            passwordExpiration: String? = nil,
            permissionProfileId: String? = nil,
            permissionProfileName: String? = nil,
            profileImageUri: String? = nil,
            sendActivationEmail: String? = nil,
            sendActivationOnInvalidLogin: String? = nil,
            signatureImageUri: String? = nil,
            subscribe: String? = nil,
            suffixName: String? = nil,
            title: String? = nil,
            uri: String? = nil,
            userAddedToAccountDateTime: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            userProfileLastModifiedDate: String? = nil,
            userSettings: Docusign.Esignature.Indirect<Docusign.Esignature.UserSettingsInformation>? = nil,
            userStatus: String? = nil,
            userType: String? = nil,
            workAddress: Docusign.Esignature.AddressInformation? = nil
        ) {
            self.activationAccessCode = activationAccessCode
            self.company = company
            self.connectConfigurations = connectConfigurations
            self.countryCode = countryCode
            self.createdDateTime = createdDateTime
            self.customSettings = customSettings
            self.defaultAccountId = defaultAccountId
            self.email = email
            self.enableConnectForUser = enableConnectForUser
            self.errorDetails = errorDetails
            self.firstName = firstName
            self.forgottenPasswordInfo = forgottenPasswordInfo
            self.groupList = groupList
            self.hasRemoteNotary = hasRemoteNotary
            self.homeAddress = homeAddress
            self.initialsImageUri = initialsImageUri
            self.isAdmin = isAdmin
            self.isAlternateAdmin = isAlternateAdmin
            self.isManagedByScim = isManagedByScim
            self.isMembershipManagedByScim = isMembershipManagedByScim
            self.isNarEnabled = isNarEnabled
            self.jobTitle = jobTitle
            self.lastLogin = lastLogin
            self.lastName = lastName
            self.licenseStatus = licenseStatus
            self.licenseType = licenseType
            self.loginStatus = loginStatus
            self.middleName = middleName
            self.password = password
            self.passwordExpiration = passwordExpiration
            self.permissionProfileId = permissionProfileId
            self.permissionProfileName = permissionProfileName
            self.profileImageUri = profileImageUri
            self.sendActivationEmail = sendActivationEmail
            self.sendActivationOnInvalidLogin = sendActivationOnInvalidLogin
            self.signatureImageUri = signatureImageUri
            self.subscribe = subscribe
            self.suffixName = suffixName
            self.title = title
            self.uri = uri
            self.userAddedToAccountDateTime = userAddedToAccountDateTime
            self.userId = userId
            self.userName = userName
            self.userProfileLastModifiedDate = userProfileLastModifiedDate
            self.userSettings = userSettings
            self.userStatus = userStatus
            self.userType = userType
            self.workAddress = workAddress
        }
    }
}
