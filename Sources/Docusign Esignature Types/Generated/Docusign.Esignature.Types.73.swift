import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserProfile: Hashable, Sendable, JSON.Coded {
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
