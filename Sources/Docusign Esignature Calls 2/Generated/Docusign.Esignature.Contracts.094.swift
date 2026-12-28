public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct User: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func user(_ userId: String) -> Docusign.Esignature.Path.Account.User { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User {
    public func get(additionalInfo: String? = nil, email: String? = nil, includeLicense: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformation {
        try await self.contract.accounts.users.get(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Request.GetQuery(additionalInfo: additionalInfo, email: email, includeLicense: includeLicense)
        )
    }

    public func update(
        _ query: DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserIdQuery,
        _ request: DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdUserId
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformation {
        try await self.contract.accounts.users.update(accountId: self.accountId, userId: self.userId, query, request)
    }
}
