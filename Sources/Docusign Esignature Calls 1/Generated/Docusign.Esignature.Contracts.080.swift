import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Settings {
    public struct NotificationDefaults: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Settings {
    public var notificationDefaults: Docusign.Esignature.Path.Account.Settings.NotificationDefaults { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Settings.NotificationDefaults {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotificationDefaults {
        try await self.contract.accounts.settings.notificationDefaults.get(accountId: self.accountId)
    }

    public func update(
        apiEmailNotifications: Docusign.Esignature.NotificationDefaultSettings? = nil,
        emailNotifications: Docusign.Esignature.NotificationDefaultSettings? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotificationDefaults {
        try await self.contract.accounts.settings.notificationDefaults.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Settings.NotificationDefaults.Request.Update(apiEmailNotifications: apiEmailNotifications, emailNotifications: emailNotifications)
        )
    }
}
