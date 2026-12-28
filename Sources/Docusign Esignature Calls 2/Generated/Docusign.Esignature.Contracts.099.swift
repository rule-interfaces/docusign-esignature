public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.User {
    public struct CustomSettings: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public var customSettings: Docusign.Esignature.Path.Account.User.CustomSettings { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Docusign.Esignature.Path.Account.User.CustomSettings {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomSettingsInformation {
        try await self.contract.accounts.users.customSettings.list(accountId: self.accountId, userId: self.userId)
    }

    public func update(customSettings: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomSettingsInformation {
        try await self.contract.accounts.users.customSettings.update(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request.Update(customSettings: customSettings)
        )
    }

    public func delete(customSettings: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomSettingsInformation {
        try await self.contract.accounts.users.customSettings.delete(
            accountId: self.accountId,
            userId: self.userId,
            DocusignEsignatureContracts3.Accounts.Users.CustomSettings.Request.Delete(customSettings: customSettings)
        )
    }
}
