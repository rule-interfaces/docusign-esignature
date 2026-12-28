public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct Authorization: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public var authorization: Docusign.Esignature.Path.Account.User.Authorization { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.Authorization {
    public func create(
        agentUser: Docusign.Esignature.AuthorizationUser? = nil,
        endDate: String? = nil,
        permission: String? = nil,
        startDate: String? = nil,
        taskSource: String? = nil,
        taskType: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserAuthorization {
        try await self.contract.accounts.users.authorization.create(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.Authorization.Request.Create(
                agentUser: agentUser,
                endDate: endDate,
                permission: permission,
                startDate: startDate,
                taskSource: taskSource,
                taskType: taskType
            )
        )
    }
}
