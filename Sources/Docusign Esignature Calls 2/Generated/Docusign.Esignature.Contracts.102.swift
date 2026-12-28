public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.User {
    public struct Settings: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public var settings: Docusign.Esignature.Path.Account.User.Settings { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.Settings {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSettingsInformation {
        try await self.contract.accounts.users.settings.get(accountId: self.accountId, userId: self.userId)
    }

    public func update(
        _ query: DocusignEsignatureContracts3.Accounts.Users.Settings.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts3.Accounts.Users.Settings.Request.Update
    ) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.users.settings.update(accountId: self.accountId, userId: self.userId, query, request)
    }
}
