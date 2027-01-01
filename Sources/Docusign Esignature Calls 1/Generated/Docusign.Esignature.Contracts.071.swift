import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct PermissionProfiles: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var permissionProfiles: Docusign.Esignature.Path.Account.PermissionProfiles { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.PermissionProfiles {
    public func list(include: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfileInformation {
        try await self.contract.accounts.permissionProfiles.list(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.ListQuery(include: include))
    }

    public func create(
        include: String? = nil,
        modifiedByUsername: String? = nil,
        modifiedDateTime: String? = nil,
        permissionProfileId: String? = nil,
        permissionProfileName: String? = nil,
        settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>? = nil,
        userCount: String? = nil,
        users: [Docusign.Esignature.UserInformation]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfile {
        try await self.contract.accounts.permissionProfiles.create(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.CreateQuery(include: include),
            DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.Create(
                modifiedByUsername: modifiedByUsername,
                modifiedDateTime: modifiedDateTime,
                permissionProfileId: permissionProfileId,
                permissionProfileName: permissionProfileName,
                settings: settings,
                userCount: userCount,
                users: users
            )
        )
    }
}
