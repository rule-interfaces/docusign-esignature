public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct CustomFields: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var customFields: Docusign.Esignature.Path.Account.CustomFields { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.CustomFields {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountCustomFields { try await self.contract.accounts.customFields.get(accountId: self.accountId) }

    public func create(
        _ query: DocusignEsignatureContracts1.Accounts.CustomFields.Request.CreateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.CustomFields.Request.Create
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountCustomFields {
        try await self.contract.accounts.customFields.create(accountId: self.accountId, query, request)
    }
}
