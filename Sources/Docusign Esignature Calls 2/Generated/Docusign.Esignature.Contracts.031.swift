public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Attachment: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let attachmentId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public func attachment(_ attachmentId: String) -> Docusign.Esignature.Path.Account.Envelope.Attachment {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, attachmentId: attachmentId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Attachment {
    public func get() async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.envelopes.attachments.get(accountId: self.accountId, envelopeId: self.envelopeId, attachmentId: self.attachmentId)
    }

    public func update(
        accessControl: String? = nil,
        attachmentId: String? = nil,
        attachmentType: String? = nil,
        data: String? = nil,
        label: String? = nil,
        name: String? = nil,
        remoteUrl: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeAttachmentsResult {
        try await self.contract.accounts.envelopes.attachments.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            attachmentId: self.attachmentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Attachments.Request.UpdateAccountIdEnvelopeIdAttachmentId(
                accessControl: accessControl,
                attachmentId: attachmentId,
                attachmentType: attachmentType,
                data: data,
                label: label,
                name: name,
                remoteUrl: remoteUrl
            )
        )
    }
}
