public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct Profile: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public var profile: Docusign.Esignature.Path.Account.User.Profile { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.Profile {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserProfile {
        try await self.contract.accounts.users.profile.get(accountId: self.accountId, userId: self.userId)
    }

    public func update(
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
    ) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.users.profile.update(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Profile.Request.Update(
                address: address,
                authenticationMethods: authenticationMethods,
                companyName: companyName,
                displayOrganizationInfo: displayOrganizationInfo,
                displayPersonalInfo: displayPersonalInfo,
                displayProfile: displayProfile,
                displayUsageHistory: displayUsageHistory,
                profileImageUri: profileImageUri,
                title: title,
                usageHistory: usageHistory,
                userDetails: userDetails,
                userProfileLastModifiedDate: userProfileLastModifiedDate
            )
        )
    }
}
