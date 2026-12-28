public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Document.Page {
    public struct PageImage: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
        package let pageNumber: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Page {
    public var pageImage: Docusign.Esignature.Path.Account.Envelope.Document.Page.PageImage {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId, pageNumber: pageNumber)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Page.PageImage {
    public func get(dpi: String? = nil, maxHeight: String? = nil, maxWidth: String? = nil, showChanges: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.envelopes.documents.pages.pageImage.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            pageNumber: self.pageNumber,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage.Request.GetQuery(dpi: dpi, maxHeight: maxHeight, maxWidth: maxWidth, showChanges: showChanges)
        )
    }

    public func update(password: String? = nil, rotate: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.envelopes.documents.pages.pageImage.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            pageNumber: self.pageNumber,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.PageImage.Request.Update(password: password, rotate: rotate)
        )
    }
}
