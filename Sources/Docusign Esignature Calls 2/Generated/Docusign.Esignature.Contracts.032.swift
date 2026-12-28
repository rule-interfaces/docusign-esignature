public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope {
    public struct Document: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public func document(_ documentId: String) -> Docusign.Esignature.Path.Account.Envelope.Document {
        .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId)
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public func get(
        certificate: String? = nil,
        documentsByUserid: String? = nil,
        encoding: String? = nil,
        encrypt: String? = nil,
        language: String? = nil,
        recipientId: String? = nil,
        sharedUserId: String? = nil,
        showChanges: String? = nil,
        watermark: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.envelopes.documents.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Request.GetQuery(
                certificate: certificate,
                documentsByUserid: documentsByUserid,
                encoding: encoding,
                encrypt: encrypt,
                language: language,
                recipientId: recipientId,
                sharedUserId: sharedUserId,
                showChanges: showChanges,
                watermark: watermark
            )
        )
    }

    public func update(_ request: [Byte]) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocument {
        try await self.contract.accounts.envelopes.documents.update(accountId: self.accountId, envelopeId: self.envelopeId, documentId: self.documentId, request)
    }

    public func responsiveHtmlPreview(
        displayAnchorPrefix: String? = nil,
        displayAnchors: [Docusign.Esignature.DocumentHtmlDisplayAnchor]? = nil,
        displayOrder: String? = nil,
        displayPageNumber: String? = nil,
        documentGuid: String? = nil,
        documentId: String? = nil,
        headerLabel: String? = nil,
        maxScreenWidth: String? = nil,
        removeEmptyTags: String? = nil,
        showMobileOptimizedToggle: String? = nil,
        source: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitions {
        try await self.contract.accounts.envelopes.documents.responsiveHtmlPreview(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Request.ResponsiveHtmlPreview(
                displayAnchorPrefix: displayAnchorPrefix,
                displayAnchors: displayAnchors,
                displayOrder: displayOrder,
                displayPageNumber: displayPageNumber,
                documentGuid: documentGuid,
                documentId: documentId,
                headerLabel: headerLabel,
                maxScreenWidth: maxScreenWidth,
                removeEmptyTags: removeEmptyTags,
                showMobileOptimizedToggle: showMobileOptimizedToggle,
                source: source
            )
        )
    }
}
