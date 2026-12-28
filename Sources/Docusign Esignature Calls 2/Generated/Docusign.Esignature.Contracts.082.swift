public import Byte
public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Template {
    public struct Document: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public func document(_ documentId: String) -> Docusign.Esignature.Path.Account.Template.Document {
        .init(contract: contract, accountId: accountId, templateId: templateId, documentId: documentId)
    }
}

extension Docusign.Esignature.Path.Account.Template.Document {
    public func get(encrypt: String? = nil, fileType: String? = nil, showChanges: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.templates.documents.get(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.GetQuery(encrypt: encrypt, fileType: fileType, showChanges: showChanges)
        )
    }

    public func update(
        _ query: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdDocumentIdQuery,
        _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdDocumentId
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocument {
        try await self.contract.accounts.templates.documents.update(accountId: self.accountId, templateId: self.templateId, documentId: self.documentId, query, request)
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
        try await self.contract.accounts.templates.documents.responsiveHtmlPreview(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.ResponsiveHtmlPreview(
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
