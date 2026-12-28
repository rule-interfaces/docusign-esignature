import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.ConnectConfiguration.All {
    public struct Users: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let connectId: String
    }
}

extension Docusign.Esignature.Path.Account.ConnectConfiguration.All {
    public var users: Docusign.Esignature.Path.Account.ConnectConfiguration.All.Users { .init(contract: contract, accountId: accountId, connectId: connectId) }
}

extension Docusign.Esignature.Path.Account.ConnectConfiguration.All.Users {
    public func list(
        count: String? = nil,
        domainUsersOnly: String? = nil,
        emailSubstring: String? = nil,
        startPosition: String? = nil,
        status: String? = nil,
        userNameSubstring: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.IntegratedConnectUserInfoList {
        try await self.contract.accounts.connect.all.users.list(
            accountId: self.accountId,
            connectId: self.connectId,
            DocusignEsignatureContracts1.Accounts.Connect.All.Users.Request.ListQuery(
                count: count,
                domainUsersOnly: domainUsersOnly,
                emailSubstring: emailSubstring,
                startPosition: startPosition,
                status: status,
                userNameSubstring: userNameSubstring
            )
        )
    }
}
