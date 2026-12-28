public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.User.Authorizations {
    public struct Agent: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User.Authorizations {
    public var agent: Docusign.Esignature.Path.Account.User.Authorizations.Agent { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.Authorizations.Agent {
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
        try await self.contract.accounts.users.authorizations.agent.list(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Authorizations.Agent.Request.ListQuery(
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
}
