public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public struct Templates: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public var templates: Docusign.Esignature.Path.Account.Envelope.Document.Templates { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Templates {
    public func list(include: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateInformation {
        try await self.contract.accounts.envelopes.documents.templates.list(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.ListQuery(include: include)
        )
    }

    public func create(
        preserveTemplateRecipient: String? = nil,
        documentTemplates: [Docusign.Esignature.DocumentTemplate]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentTemplateList {
        try await self.contract.accounts.envelopes.documents.templates.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.CreateQuery(preserveTemplateRecipient: preserveTemplateRecipient),
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Templates.Request.Create(documentTemplates: documentTemplates)
        )
    }
}
