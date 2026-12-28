import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts3.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var authorization: DocusignEsignatureContracts3.Accounts.Users.Authorization { get }
            var authorizations: DocusignEsignatureContracts3.Accounts.Users.Authorizations { get }
            var cloudStorage: DocusignEsignatureContracts3.Accounts.Users.CloudStorage { get }
            var customSettings: DocusignEsignatureContracts3.Accounts.Users.CustomSettings { get }
            var profile: DocusignEsignatureContracts3.Accounts.Users.Profile { get }
            var settings: DocusignEsignatureContracts3.Accounts.Users.Settings { get }
            var signatures: DocusignEsignatureContracts3.Accounts.Users.Signatures { get }
            func list(accountId: String, _ query: DocusignEsignatureContracts3.Accounts.Users.Request.ListQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformationList
            func create(accountId: String, _ request: DocusignEsignatureContracts3.Accounts.Users.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NewUsersSummary
            func update(
                accountId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdQuery2,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformationList
            func delete(
                accountId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Request.DeleteQuery,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UsersResponse
            func get(
                accountId: String,
                userId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformation
            func update(
                accountId: String,
                userId: String,
                _ query: DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserIdQuery,
                _ request: DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformation
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Request.Create.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.UpdateAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdQuery2.self)
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Request.DeleteQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.UpdateAccountIdUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserIdQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserId.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var additionalInfo: String?
        public var alternateAdminsOnly: String?
        public var count: String?
        public var domainUsersOnly: String?
        public var email: String?
        public var emailSubstring: String?
        public var groupId: String?
        public var includeLicense: String?
        public var includeUsersettingsForCsv: String?
        public var loginStatus: String?
        public var notGroupId: String?
        public var startPosition: String?
        public var status: String?
        public var userNameSubstring: String?

        public init(
            additionalInfo: String? = nil,
            alternateAdminsOnly: String? = nil,
            count: String? = nil,
            domainUsersOnly: String? = nil,
            email: String? = nil,
            emailSubstring: String? = nil,
            groupId: String? = nil,
            includeLicense: String? = nil,
            includeUsersettingsForCsv: String? = nil,
            loginStatus: String? = nil,
            notGroupId: String? = nil,
            startPosition: String? = nil,
            status: String? = nil,
            userNameSubstring: String? = nil
        ) {
            self.additionalInfo = additionalInfo
            self.alternateAdminsOnly = alternateAdminsOnly
            self.count = count
            self.domainUsersOnly = domainUsersOnly
            self.email = email
            self.emailSubstring = emailSubstring
            self.groupId = groupId
            self.includeLicense = includeLicense
            self.includeUsersettingsForCsv = includeUsersettingsForCsv
            self.loginStatus = loginStatus
            self.notGroupId = notGroupId
            self.startPosition = startPosition
            self.status = status
            self.userNameSubstring = userNameSubstring
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("newUsers")
        public var newUsers: [Docusign.Esignature.UserInformation]?

        public init(newUsers: [Docusign.Esignature.UserInformation]? = nil) {
            self.newUsers = newUsers
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdQuery2: Hashable, Sendable, Form.Coded {
        public var allowAllLanguages: String?

        public init(allowAllLanguages: String? = nil) {
            self.allowAllLanguages = allowAllLanguages
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdQuery: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?
        public var users: [Docusign.Esignature.UserInformation]?

        public init(
            endPosition: String? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil,
            users: [Docusign.Esignature.UserInformation]? = nil
        ) {
            self.endPosition = endPosition
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
            self.users = users
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var delete: String?

        public init(delete: String? = nil) {
            self.delete = delete
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var users: [Docusign.Esignature.UserInfo]?

        public init(users: [Docusign.Esignature.UserInfo]? = nil) {
            self.users = users
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var additionalInfo: String?
        public var email: String?
        public var includeLicense: String?

        public init(additionalInfo: String? = nil, email: String? = nil, includeLicense: String? = nil) {
            self.additionalInfo = additionalInfo
            self.email = email
            self.includeLicense = includeLicense
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdUserIdQuery: Hashable, Sendable, Form.Coded {
        public var allowAllLanguages: String?

        public init(allowAllLanguages: String? = nil) {
            self.allowAllLanguages = allowAllLanguages
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdUserId: Hashable, Sendable, JSON.Coded {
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
