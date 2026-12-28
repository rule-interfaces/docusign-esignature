import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.ConnectConfiguration {
    public struct Users: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let connectId: String
    }
}

extension Docusign.Esignature.Path.Account.ConnectConfiguration {
    public var users: Docusign.Esignature.Path.Account.ConnectConfiguration.Users { .init(contract: contract, accountId: accountId, connectId: connectId) }
}

extension Docusign.Esignature.Path.Account.ConnectConfiguration.Users {
    public func list(
        count: String? = nil,
        emailSubstring: String? = nil,
        listIncludedUsers: String? = nil,
        startPosition: String? = nil,
        status: String? = nil,
        userNameSubstring: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.IntegratedUserInfoList {
        try await self.contract.accounts.connect.users.list(
            accountId: self.accountId,
            connectId: self.connectId,
            DocusignEsignatureContracts1.Accounts.Connect.Users.Request.ListQuery(
                count: count,
                emailSubstring: emailSubstring,
                listIncludedUsers: listIncludedUsers,
                startPosition: startPosition,
                status: status,
                userNameSubstring: userNameSubstring
            )
        )
    }
}
