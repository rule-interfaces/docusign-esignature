public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public struct Page: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
        package let pageNumber: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public func page(_ pageNumber: String) -> Docusign.Esignature.Path.Account.Envelope.Document.Page {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId, pageNumber: pageNumber)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Page {
    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.documents.pages.delete(accountId: self.accountId, envelopeId: self.envelopeId, documentId: self.documentId, pageNumber: self.pageNumber)
    }
}
