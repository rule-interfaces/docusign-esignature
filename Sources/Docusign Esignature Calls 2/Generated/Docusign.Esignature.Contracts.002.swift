public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Attachments: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var attachments: Docusign.Esignature.Path.Account.Envelope.Attachments { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Attachments {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult {
        try await self.contract.accounts.envelopes.attachments.list(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func update(attachments: [Docusign.Esignature.Attachment]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult {
        try await self.contract.accounts.envelopes.attachments.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.UpdateAccountIdEnvelopeIdRequest(attachments: attachments)
        )
    }

    public func delete(attachments: [Docusign.Esignature.Attachment]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult {
        try await self.contract.accounts.envelopes.attachments.delete(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.Delete(attachments: attachments)
        )
    }
}
