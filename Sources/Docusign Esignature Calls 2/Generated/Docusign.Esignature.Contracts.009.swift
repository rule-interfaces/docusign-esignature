public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope {
    public struct EmailSettings: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var emailSettings: Docusign.Esignature.Path.Account.Envelope.EmailSettings { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.EmailSettings {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings {
        try await self.contract.accounts.envelopes.emailSettings.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func create(
        bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]? = nil,
        replyEmailAddressOverride: String? = nil,
        replyEmailNameOverride: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings {
        try await self.contract.accounts.envelopes.emailSettings.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request.Create(
                bccEmailAddresses: bccEmailAddresses,
                replyEmailAddressOverride: replyEmailAddressOverride,
                replyEmailNameOverride: replyEmailNameOverride
            )
        )
    }

    public func update(
        bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]? = nil,
        replyEmailAddressOverride: String? = nil,
        replyEmailNameOverride: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings {
        try await self.contract.accounts.envelopes.emailSettings.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings.Request.Update(
                bccEmailAddresses: bccEmailAddresses,
                replyEmailAddressOverride: replyEmailAddressOverride,
                replyEmailNameOverride: replyEmailNameOverride
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EmailSettings {
        try await self.contract.accounts.envelopes.emailSettings.delete(accountId: self.accountId, envelopeId: self.envelopeId)
    }
}
