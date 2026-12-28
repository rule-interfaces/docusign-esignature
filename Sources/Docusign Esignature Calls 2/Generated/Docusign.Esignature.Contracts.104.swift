public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct AuthorizationStep: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
        package let authorizationId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public func authorization(_ authorizationId: String) -> Docusign.Esignature.Path.Account.User.AuthorizationStep {
        .init(contract: contract, accountId: accountId, userId: userId, authorizationId: authorizationId)
    }
}

extension Docusign.Esignature.Path.Account.User.AuthorizationStep {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorization {
        try await self.contract.accounts.users.authorization.get(accountId: self.accountId, userId: self.userId, authorizationId: self.authorizationId)
    }

    public func update(endDate: String? = nil, startDate: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorization {
        try await self.contract.accounts.users.authorization.update(
            accountId: self.accountId,
            userId: self.userId,
            authorizationId: self.authorizationId,
            DocusignEsignatureContracts3.Accounts.Users.Authorization.Request.Update(endDate: endDate, startDate: startDate)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.users.authorization.delete(accountId: self.accountId, userId: self.userId, authorizationId: self.authorizationId)
    }
}
