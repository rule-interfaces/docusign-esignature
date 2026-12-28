public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Template {
    public struct Notification: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public var notification: Docusign.Esignature.Path.Account.Template.Notification { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.Notification {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification {
        try await self.contract.accounts.templates.notification.get(accountId: self.accountId, templateId: self.templateId)
    }

    public func update(
        expirations: Docusign.Esignature.Expirations? = nil,
        password: String? = nil,
        reminders: Docusign.Esignature.Reminders? = nil,
        useAccountDefaults: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification {
        try await self.contract.accounts.templates.notification.update(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Notification.Request.Update(expirations: expirations, password: password, reminders: reminders, useAccountDefaults: useAccountDefaults)
        )
    }
}
