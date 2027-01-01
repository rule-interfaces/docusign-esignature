public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Recipients: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var recipients: Docusign.Esignature.Path.Account.Envelope.Recipients { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Recipients {
    public func get(
        includeAnchorTabLocations: String? = nil,
        includeExtended: String? = nil,
        includeMetadata: String? = nil,
        includeTabs: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients {
        try await self.contract.accounts.envelopes.recipients.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.GetQuery(
                includeAnchorTabLocations: includeAnchorTabLocations,
                includeExtended: includeExtended,
                includeMetadata: includeMetadata,
                includeTabs: includeTabs
            )
        )
    }

    public func create(
        resendEnvelope: String? = nil,
        agents: [Docusign.Esignature.Agent]? = nil,
        authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]? = nil,
        carbonCopies: [Docusign.Esignature.CarbonCopy]? = nil,
        certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]? = nil,
        currentRoutingOrder: String? = nil,
        editors: [Docusign.Esignature.Editor]? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        inPersonSigners: [Docusign.Esignature.InPersonSigner]? = nil,
        intermediaries: [Docusign.Esignature.Intermediary]? = nil,
        notaries: [Docusign.Esignature.NotaryRecipient]? = nil,
        notaryWitnesses: [Docusign.Esignature.NotaryWitness]? = nil,
        participants: [Docusign.Esignature.Participant]? = nil,
        recipientCount: String? = nil,
        seals: [Docusign.Esignature.SealSign]? = nil,
        signers: [Docusign.Esignature.Signer]? = nil,
        witnesses: [Docusign.Esignature.Witness]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients {
        try await self.contract.accounts.envelopes.recipients.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.CreateQuery(resendEnvelope: resendEnvelope),
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.Create(
                agents: agents,
                authorizedSignatories: authorizedSignatories,
                carbonCopies: carbonCopies,
                certifiedDeliveries: certifiedDeliveries,
                currentRoutingOrder: currentRoutingOrder,
                editors: editors,
                errorDetails: errorDetails,
                inPersonSigners: inPersonSigners,
                intermediaries: intermediaries,
                notaries: notaries,
                notaryWitnesses: notaryWitnesses,
                participants: participants,
                recipientCount: recipientCount,
                seals: seals,
                signers: signers,
                witnesses: witnesses
            )
        )
    }

    public func update(
        combineSameOrderRecipients: String? = nil,
        offlineSigning: String? = nil,
        resendEnvelope: String? = nil,
        agents: [Docusign.Esignature.Agent]? = nil,
        authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]? = nil,
        carbonCopies: [Docusign.Esignature.CarbonCopy]? = nil,
        certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]? = nil,
        currentRoutingOrder: String? = nil,
        editors: [Docusign.Esignature.Editor]? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        inPersonSigners: [Docusign.Esignature.InPersonSigner]? = nil,
        intermediaries: [Docusign.Esignature.Intermediary]? = nil,
        notaries: [Docusign.Esignature.NotaryRecipient]? = nil,
        notaryWitnesses: [Docusign.Esignature.NotaryWitness]? = nil,
        participants: [Docusign.Esignature.Participant]? = nil,
        recipientCount: String? = nil,
        seals: [Docusign.Esignature.SealSign]? = nil,
        signers: [Docusign.Esignature.Signer]? = nil,
        witnesses: [Docusign.Esignature.Witness]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.RecipientsUpdateSummary {
        try await self.contract.accounts.envelopes.recipients.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.UpdateQuery(
                combineSameOrderRecipients: combineSameOrderRecipients,
                offlineSigning: offlineSigning,
                resendEnvelope: resendEnvelope
            ),
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.Update(
                agents: agents,
                authorizedSignatories: authorizedSignatories,
                carbonCopies: carbonCopies,
                certifiedDeliveries: certifiedDeliveries,
                currentRoutingOrder: currentRoutingOrder,
                editors: editors,
                errorDetails: errorDetails,
                inPersonSigners: inPersonSigners,
                intermediaries: intermediaries,
                notaries: notaries,
                notaryWitnesses: notaryWitnesses,
                participants: participants,
                recipientCount: recipientCount,
                seals: seals,
                signers: signers,
                witnesses: witnesses
            )
        )
    }

    public func delete(
        agents: [Docusign.Esignature.Agent]? = nil,
        authorizedSignatories: [Docusign.Esignature.AuthorizedSignatory]? = nil,
        carbonCopies: [Docusign.Esignature.CarbonCopy]? = nil,
        certifiedDeliveries: [Docusign.Esignature.CertifiedDelivery]? = nil,
        currentRoutingOrder: String? = nil,
        editors: [Docusign.Esignature.Editor]? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        inPersonSigners: [Docusign.Esignature.InPersonSigner]? = nil,
        intermediaries: [Docusign.Esignature.Intermediary]? = nil,
        notaries: [Docusign.Esignature.NotaryRecipient]? = nil,
        notaryWitnesses: [Docusign.Esignature.NotaryWitness]? = nil,
        participants: [Docusign.Esignature.Participant]? = nil,
        recipientCount: String? = nil,
        seals: [Docusign.Esignature.SealSign]? = nil,
        signers: [Docusign.Esignature.Signer]? = nil,
        witnesses: [Docusign.Esignature.Witness]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeRecipients {
        try await self.contract.accounts.envelopes.recipients.delete(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Recipients.Request.DeleteAccountIdEnvelopeIdRequest(
                agents: agents,
                authorizedSignatories: authorizedSignatories,
                carbonCopies: carbonCopies,
                certifiedDeliveries: certifiedDeliveries,
                currentRoutingOrder: currentRoutingOrder,
                editors: editors,
                errorDetails: errorDetails,
                inPersonSigners: inPersonSigners,
                intermediaries: intermediaries,
                notaries: notaries,
                notaryWitnesses: notaryWitnesses,
                participants: participants,
                recipientCount: recipientCount,
                seals: seals,
                signers: signers,
                witnesses: witnesses
            )
        )
    }
}
