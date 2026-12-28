import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Settings {
    public struct BccEmailArchive: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let bccEmailArchiveId: String
    }
}

extension Docusign.Esignature.Path.Account.Settings {
    public func bccEmailArchive(_ bccEmailArchiveId: String) -> Docusign.Esignature.Path.Account.Settings.BccEmailArchive {
        .init(contract: contract, accountId: accountId, bccEmailArchiveId: bccEmailArchiveId)
    }
}

extension Docusign.Esignature.Path.Account.Settings.BccEmailArchive {
    public func get(count: String? = nil, startPosition: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BccEmailArchiveHistoryList {
        try await self.contract.accounts.settings.bccEmailArchives.get(
            accountId: self.accountId,
            bccEmailArchiveId: self.bccEmailArchiveId,
            DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.GetQuery(count: count, startPosition: startPosition)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.settings.bccEmailArchives.delete(accountId: self.accountId, bccEmailArchiveId: self.bccEmailArchiveId)
    }
}
