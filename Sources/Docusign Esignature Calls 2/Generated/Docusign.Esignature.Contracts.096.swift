public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.User {
    public struct Authorizations: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public var authorizations: Docusign.Esignature.Path.Account.User.Authorizations { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.Authorizations {
    public func list(
        activeOnly: String? = nil,
        count: String? = nil,
        emailSubstring: String? = nil,
        includeClosedUsers: String? = nil,
        permissions: String? = nil,
        startPosition: String? = nil,
        taskSource: String? = nil,
        taskType: String? = nil,
        userNameSubstring: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorizations {
        try await self.contract.accounts.users.authorizations.list(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.ListQuery(
                activeOnly: activeOnly,
                count: count,
                emailSubstring: emailSubstring,
                includeClosedUsers: includeClosedUsers,
                permissions: permissions,
                startPosition: startPosition,
                taskSource: taskSource,
                taskType: taskType,
                userNameSubstring: userNameSubstring
            )
        )
    }

    public func create(authorizations: [Docusign.Esignature.UserAuthorizationCreateRequestWithId]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorizationsResponse {
        try await self.contract.accounts.users.authorizations.create(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.Create(authorizations: authorizations)
        )
    }

    public func delete(authorizations: [String]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorizationsDeleteResponse {
        try await self.contract.accounts.users.authorizations.delete(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Authorizations.Request.Delete(authorizations: authorizations)
        )
    }
}
