public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Templates: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var templates: Docusign.Esignature.Path.Account.Envelope.Templates { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Templates {
    public func list(include: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateInformation {
        try await self.contract.accounts.envelopes.templates.list(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Templates.Request.ListQuery(include: include)
        )
    }

    public func create(
        preserveTemplateRecipient: String? = nil,
        documentTemplates: [Docusign.Esignature.DocumentTemplate]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentTemplateList {
        try await self.contract.accounts.envelopes.templates.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Templates.Request.CreateQuery(preserveTemplateRecipient: preserveTemplateRecipient),
            DocusignEsignatureContracts1.Accounts.Envelopes.Templates.Request.Create(documentTemplates: documentTemplates)
        )
    }
}
