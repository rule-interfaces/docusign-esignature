public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Template {
    public struct Recipients: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public var recipients: Docusign.Esignature.Path.Account.Template.Recipients { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.Recipients {
    public func get(includeAnchorTabLocations: String? = nil, includeExtended: String? = nil, includeTabs: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Recipients {
        try await self.contract.accounts.templates.recipients.get(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.GetQuery(
                includeAnchorTabLocations: includeAnchorTabLocations,
                includeExtended: includeExtended,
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
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Recipients {
        try await self.contract.accounts.templates.recipients.create(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.CreateQuery(resendEnvelope: resendEnvelope),
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.Create(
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
        try await self.contract.accounts.templates.recipients.update(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.UpdateQuery(resendEnvelope: resendEnvelope),
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.Update(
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
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Recipients {
        try await self.contract.accounts.templates.recipients.delete(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.Recipients.Request.DeleteAccountIdTemplateIdRequest(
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
