public import Docusign_Esignature_Types

extension Docusign.Esignature.Path {
    public struct Account: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path {
    public func account(_ accountId: String) -> Docusign.Esignature.Path.Account { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account {
    public func get(includeAccountSettings: String? = nil, includeTrialEligibility: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountInformation {
        try await self.contract.accounts.get(
            accountId: self.accountId,
            DocusignEsignatureContracts.API.Accounts.Request.GetQuery(includeAccountSettings: includeAccountSettings, includeTrialEligibility: includeTrialEligibility)
        )
    }

    public func delete(redactUserData: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.delete(accountId: self.accountId, DocusignEsignatureContracts.API.Accounts.Request.DeleteQuery(redactUserData: redactUserData))
    }
}
