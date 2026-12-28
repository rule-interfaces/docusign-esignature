import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts3.Accounts.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Profile: Profile.Interface, Sendable {
        public protocol Interface {
            var image: DocusignEsignatureContracts3.Accounts.Users.Profile.Image { get }
            func get(accountId: String, userId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserProfile
            func update(accountId: String, userId: String, _ request: DocusignEsignatureContracts3.Accounts.Users.Profile.Request.Update) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "profile"
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "profile"
        HTTP.Body.json(DocusignEsignatureContracts3.Accounts.Users.Profile.Request.Update.self)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: Docusign.Esignature.AddressInformation?
        @Named("authenticationMethods")
        public var authenticationMethods: [Docusign.Esignature.AuthenticationMethod]?
        @Named("companyName")
        public var companyName: String?
        @Named("displayOrganizationInfo")
        public var displayOrganizationInfo: String?
        @Named("displayPersonalInfo")
        public var displayPersonalInfo: String?
        @Named("displayProfile")
        public var displayProfile: String?
        @Named("displayUsageHistory")
        public var displayUsageHistory: String?
        @Named("profileImageUri")
        public var profileImageUri: String?
        public var title: String?
        @Named("usageHistory")
        public var usageHistory: Docusign.Esignature.UsageHistory?
        @Named("userDetails")
        public var userDetails: Docusign.Esignature.UserInformation?
        @Named("userProfileLastModifiedDate")
        public var userProfileLastModifiedDate: String?

        @inline(never)
        public init(
            address: Docusign.Esignature.AddressInformation? = nil,
            authenticationMethods: [Docusign.Esignature.AuthenticationMethod]? = nil,
            companyName: String? = nil,
            displayOrganizationInfo: String? = nil,
            displayPersonalInfo: String? = nil,
            displayProfile: String? = nil,
            displayUsageHistory: String? = nil,
            profileImageUri: String? = nil,
            title: String? = nil,
            usageHistory: Docusign.Esignature.UsageHistory? = nil,
            userDetails: Docusign.Esignature.UserInformation? = nil,
            userProfileLastModifiedDate: String? = nil
        ) {
            self.address = address
            self.authenticationMethods = authenticationMethods
            self.companyName = companyName
            self.displayOrganizationInfo = displayOrganizationInfo
            self.displayPersonalInfo = displayPersonalInfo
            self.displayProfile = displayProfile
            self.displayUsageHistory = displayUsageHistory
            self.profileImageUri = profileImageUri
            self.title = title
            self.usageHistory = usageHistory
            self.userDetails = userDetails
            self.userProfileLastModifiedDate = userProfileLastModifiedDate
        }
    }
}
