public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct CustomField: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let customFieldId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func customField(_ customFieldId: String) -> Docusign.Esignature.Path.Account.CustomField { .init(contract: contract, accountId: accountId, customFieldId: customFieldId) }
}

extension Docusign.Esignature.Path.Account.CustomField {
    public func update(
        _ query: DocusignEsignatureContracts1.Accounts.CustomFields.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.CustomFields.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountCustomFields {
        try await self.contract.accounts.customFields.update(accountId: self.accountId, customFieldId: self.customFieldId, query, request)
    }

    public func delete(applyToTemplates: String? = nil) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.customFields.delete(
            accountId: self.accountId,
            customFieldId: self.customFieldId,
            DocusignEsignatureContracts1.Accounts.CustomFields.Request.DeleteQuery(applyToTemplates: applyToTemplates)
        )
    }
}
