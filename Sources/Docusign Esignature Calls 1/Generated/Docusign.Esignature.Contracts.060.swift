import Docusign_Esignature_Contracts_1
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
        applyToTemplates: String? = nil,
        customFieldType: String? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        fieldId: String? = nil,
        listItems: [String]? = nil,
        name: String? = nil,
        required: String? = nil,
        show: String? = nil,
        value: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountCustomFields {
        try await self.contract.accounts.customFields.create(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.CustomFields.Request.CreateQuery(applyToTemplates: applyToTemplates),
            DocusignEsignatureContracts1.Accounts.CustomFields.Request.Create(
                customFieldType: customFieldType,
                errorDetails: errorDetails,
                fieldId: fieldId,
                listItems: listItems,
                name: name,
                required: required,
                show: show,
                value: value
            )
        )
    }
}
