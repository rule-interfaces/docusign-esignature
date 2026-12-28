import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account {
    public struct FavoriteTemplates: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var favoriteTemplates: Docusign.Esignature.Path.Account.FavoriteTemplates { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.FavoriteTemplates {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FavoriteTemplatesInfo { try await self.contract.accounts.favoriteTemplates.list(accountId: self.accountId) }

    public func update(
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]? = nil,
        templatesUpdatedCount: Int32? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FavoriteTemplatesInfo {
        try await self.contract.accounts.favoriteTemplates.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request.Update(errorDetails: errorDetails, favoriteTemplates: favoriteTemplates, templatesUpdatedCount: templatesUpdatedCount)
        )
    }

    public func delete(
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]? = nil,
        templatesUpdatedCount: Int32? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FavoriteTemplatesInfo {
        try await self.contract.accounts.favoriteTemplates.delete(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.FavoriteTemplates.Request.Delete(errorDetails: errorDetails, favoriteTemplates: favoriteTemplates, templatesUpdatedCount: templatesUpdatedCount)
        )
    }
}
