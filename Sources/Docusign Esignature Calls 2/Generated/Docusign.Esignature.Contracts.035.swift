public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public struct Pages: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public var pages: Docusign.Esignature.Path.Account.Envelope.Document.Pages { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Pages {
    public func list(
        count: String? = nil,
        dpi: String? = nil,
        maxHeight: String? = nil,
        maxWidth: String? = nil,
        nocache: String? = nil,
        showChanges: String? = nil,
        startPosition: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PageImages {
        try await self.contract.accounts.envelopes.documents.pages.list(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Pages.Request.ListQuery(
                count: count,
                dpi: dpi,
                maxHeight: maxHeight,
                maxWidth: maxWidth,
                nocache: nocache,
                showChanges: showChanges,
                startPosition: startPosition
            )
        )
    }
}
