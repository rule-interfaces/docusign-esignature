public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope.Document.Page {
    public struct Tabs: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
        package let pageNumber: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Page {
    public var tabs: Docusign.Esignature.Path.Account.Envelope.Document.Page.Tabs {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId, pageNumber: pageNumber)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Page.Tabs {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentTabs {
        try await self.contract.accounts.envelopes.documents.pages.tabs.get(accountId: self.accountId, envelopeId: self.envelopeId, documentId: self.documentId, pageNumber: self.pageNumber)
    }
}
