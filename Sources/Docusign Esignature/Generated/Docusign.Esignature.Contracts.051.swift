public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct PermissionProfile: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let permissionProfileId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func permissionProfile(_ permissionProfileId: String) -> Docusign.Esignature.Path.Account.PermissionProfile {
        .init(contract: contract, accountId: accountId, permissionProfileId: permissionProfileId)
    }
}

extension Docusign.Esignature.Path.Account.PermissionProfile {
    public func get(include: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfile {
        try await self.contract.accounts.permissionProfiles.get(
            accountId: self.accountId,
            permissionProfileId: self.permissionProfileId,
            DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.GetQuery(include: include)
        )
    }

    public func update(
        include: String? = nil,
        modifiedByUsername: String? = nil,
        modifiedDateTime: String? = nil,
        permissionProfileId: String? = nil,
        permissionProfileName: String? = nil,
        settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>? = nil,
        userCount: String? = nil,
        users: [Docusign.Esignature.UserInformation]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfile {
        try await self.contract.accounts.permissionProfiles.update(
            accountId: self.accountId,
            permissionProfileId: self.permissionProfileId,
            DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.UpdateQuery(include: include),
            DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.Update(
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

    public func delete(moveUsersTo: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.permissionProfiles.delete(
            accountId: self.accountId,
            permissionProfileId: self.permissionProfileId,
            DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.DeleteQuery(moveUsersTo: moveUsersTo)
        )
    }
}
