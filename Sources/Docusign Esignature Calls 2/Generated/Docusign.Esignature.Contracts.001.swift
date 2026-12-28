public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account {
    public struct Envelope: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func envelope(_ envelopeId: String) -> Docusign.Esignature.Path.Account.Envelope { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public func get(
        advancedUpdate: String? = nil,
        include: String? = nil,
        includeAnchorTabLocations: String? = nil,
        userId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Envelope {
        try await self.contract.accounts.envelopes.get(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Request.GetQuery(advancedUpdate: advancedUpdate, include: include, includeAnchorTabLocations: includeAnchorTabLocations, userId: userId)
        )
    }

    public func update(
        _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeUpdateSummary {
        try await self.contract.accounts.envelopes.update(accountId: self.accountId, envelopeId: self.envelopeId, query, request)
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
        try await self.contract.accounts.envelopes.responsiveHtmlPreview(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Request.ResponsiveHtmlPreview(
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
