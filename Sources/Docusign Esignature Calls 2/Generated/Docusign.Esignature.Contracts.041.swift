public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public struct Template: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public func template(_ templateId: String) -> Docusign.Esignature.Path.Account.Envelope.Document.Template {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId, templateId: templateId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Template {
    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.documents.templates.delete(accountId: self.accountId, envelopeId: self.envelopeId, documentId: self.documentId, templateId: self.templateId)
    }
}
