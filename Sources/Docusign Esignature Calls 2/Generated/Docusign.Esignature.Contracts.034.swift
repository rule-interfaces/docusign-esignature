public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public struct HtmlDefinitions: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public var htmlDefinitions: Docusign.Esignature.Path.Account.Envelope.Document.HtmlDefinitions { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.HtmlDefinitions {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitionOriginals {
        try await self.contract.accounts.envelopes.documents.htmlDefinitions.list(accountId: self.accountId, envelopeId: self.envelopeId, documentId: self.documentId)
    }
}
