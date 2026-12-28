import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Settings {
    public struct EnvelopePurgeConfiguration: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Settings {
    public var envelopePurgeConfiguration: Docusign.Esignature.Path.Account.Settings.EnvelopePurgeConfiguration { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Settings.EnvelopePurgeConfiguration {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopePurgeConfiguration {
        try await self.contract.accounts.settings.envelopePurgeConfiguration.get(accountId: self.accountId)
    }

    public func update(
        purgeEnvelopes: String? = nil,
        redactPii: String? = nil,
        removeTabsAndEnvelopeAttachments: String? = nil,
        retentionDays: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopePurgeConfiguration {
        try await self.contract.accounts.settings.envelopePurgeConfiguration.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Settings.EnvelopePurgeConfiguration.Request.Update(
                purgeEnvelopes: purgeEnvelopes,
                redactPii: redactPii,
                removeTabsAndEnvelopeAttachments: removeTabsAndEnvelopeAttachments,
                retentionDays: retentionDays
            )
        )
    }
}
