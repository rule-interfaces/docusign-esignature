public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.CurrentUser.Notary {
    public struct Journals: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path.CurrentUser.Notary {
    public var journals: Docusign.Esignature.Path.CurrentUser.Notary.Journals { .init(contract: contract) }
}

extension Docusign.Esignature.Path.CurrentUser.Notary.Journals {
    public func list(count: String? = nil, searchText: String? = nil, startPosition: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJournalList {
        try await self.contract.currentUser.notary.journals.list(
            DocusignEsignatureContracts.API.CurrentUser.Notary.Journals.Request.ListQuery(count: count, searchText: searchText, startPosition: startPosition)
        )
    }
}
