public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.SigningGroup {
    public struct Users: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let signingGroupId: String
    }
}

extension Docusign.Esignature.Path.Account.SigningGroup {
    public var users: Docusign.Esignature.Path.Account.SigningGroup.Users { .init(contract: contract, accountId: accountId, signingGroupId: signingGroupId) }
}

extension Docusign.Esignature.Path.Account.SigningGroup.Users {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupUsers {
        try await self.contract.accounts.signingGroups.users.list(accountId: self.accountId, signingGroupId: self.signingGroupId)
    }

    public func update(users: [Docusign.Esignature.SigningGroupUser]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupUsers {
        try await self.contract.accounts.signingGroups.users.update(
            accountId: self.accountId,
            signingGroupId: self.signingGroupId,
            DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request.Update(users: users)
        )
    }

    public func delete(users: [Docusign.Esignature.SigningGroupUser]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroupUsers {
        try await self.contract.accounts.signingGroups.users.delete(
            accountId: self.accountId,
            signingGroupId: self.signingGroupId,
            DocusignEsignatureContracts2.Accounts.SigningGroups.Users.Request.Delete(users: users)
        )
    }
}
