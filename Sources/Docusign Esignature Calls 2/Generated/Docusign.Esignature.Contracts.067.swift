public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Template {
    public struct CustomFields: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
    }
}

extension Docusign.Esignature.Path.Account.Template {
    public var customFields: Docusign.Esignature.Path.Account.Template.CustomFields { .init(contract: contract, accountId: accountId, templateId: templateId) }
}

extension Docusign.Esignature.Path.Account.Template.CustomFields {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields {
        try await self.contract.accounts.templates.customFields.get(accountId: self.accountId, templateId: self.templateId)
    }

    public func create(
        listCustomFields: [Docusign.Esignature.ListCustomField]? = nil,
        textCustomFields: [Docusign.Esignature.TextCustomField]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields {
        try await self.contract.accounts.templates.customFields.create(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Create(listCustomFields: listCustomFields, textCustomFields: textCustomFields)
        )
    }

    public func update(
        listCustomFields: [Docusign.Esignature.ListCustomField]? = nil,
        textCustomFields: [Docusign.Esignature.TextCustomField]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields {
        try await self.contract.accounts.templates.customFields.update(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Update(listCustomFields: listCustomFields, textCustomFields: textCustomFields)
        )
    }

    public func delete(
        listCustomFields: [Docusign.Esignature.ListCustomField]? = nil,
        textCustomFields: [Docusign.Esignature.TextCustomField]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFields {
        try await self.contract.accounts.templates.customFields.delete(
            accountId: self.accountId,
            templateId: self.templateId,
            DocusignEsignatureContracts2.Accounts.Templates.CustomFields.Request.Delete(listCustomFields: listCustomFields, textCustomFields: textCustomFields)
        )
    }
}
