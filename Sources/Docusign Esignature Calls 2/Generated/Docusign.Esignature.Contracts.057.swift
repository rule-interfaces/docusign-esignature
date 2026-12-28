public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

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
        _ query: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PermissionProfile {
        try await self.contract.accounts.permissionProfiles.update(accountId: self.accountId, permissionProfileId: self.permissionProfileId, query, request)
    }

    public func delete(moveUsersTo: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.permissionProfiles.delete(
            accountId: self.accountId,
            permissionProfileId: self.permissionProfileId,
            DocusignEsignatureContracts2.Accounts.PermissionProfiles.Request.DeleteQuery(moveUsersTo: moveUsersTo)
        )
    }
}
