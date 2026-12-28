public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.Group {
    public struct Users: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Docusign.Esignature.Path.Account.Group {
    public var users: Docusign.Esignature.Path.Account.Group.Users { .init(contract: contract, accountId: accountId, groupId: groupId) }
}

extension Docusign.Esignature.Path.Account.Group.Users {
    public func list(count: String? = nil, startPosition: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupUsersResponse {
        try await self.contract.accounts.groups.users.list(
            accountId: self.accountId,
            groupId: self.groupId,
            DocusignEsignatureContracts2.Accounts.Groups.Users.Request.ListQuery(count: count, startPosition: startPosition)
        )
    }

    public func update(users: [Docusign.Esignature.UserInfo]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UsersResponse {
        try await self.contract.accounts.groups.users.update(accountId: self.accountId, groupId: self.groupId, DocusignEsignatureContracts2.Accounts.Groups.Users.Request.Update(users: users))
    }

    public func delete(users: [Docusign.Esignature.UserInfo]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UsersResponse {
        try await self.contract.accounts.groups.users.delete(accountId: self.accountId, groupId: self.groupId, DocusignEsignatureContracts2.Accounts.Groups.Users.Request.Delete(users: users))
    }
}
