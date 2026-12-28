public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Notification: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var notification: Docusign.Esignature.Path.Account.Envelope.Notification { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Notification {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification {
        try await self.contract.accounts.envelopes.notification.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func update(
        expirations: Docusign.Esignature.Expirations? = nil,
        reminders: Docusign.Esignature.Reminders? = nil,
        useAccountDefaults: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notification {
        try await self.contract.accounts.envelopes.notification.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Notification.Request.Update(expirations: expirations, reminders: reminders, useAccountDefaults: useAccountDefaults)
        )
    }
}
