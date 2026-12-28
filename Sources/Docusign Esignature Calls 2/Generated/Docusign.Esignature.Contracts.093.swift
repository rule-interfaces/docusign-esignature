public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account {
    public struct TemplatePart: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let templatePart: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func templatePart(_ templateId: String, _ templatePart: String) -> Docusign.Esignature.Path.Account.TemplatePart {
        .init(contract: contract, accountId: accountId, templateId: templateId, templatePart: templatePart)
    }
}

extension Docusign.Esignature.Path.Account.TemplatePart {
    public func update(
        endPosition: String? = nil,
        groups: [Docusign.Esignature.Group]? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation {
        try await self.contract.accounts.templates.update(
            accountId: self.accountId,
            templateId: self.templateId,
            templatePart: self.templatePart,
            DocusignEsignatureContracts2.Accounts.Templates.Request.UpdateAccountIdTemplateIdTemplatePart(
                endPosition: endPosition,
                groups: groups,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                startPosition: startPosition,
                totalSetSize: totalSetSize
            )
        )
    }

    public func delete(
        endPosition: String? = nil,
        groups: [Docusign.Esignature.Group]? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation {
        try await self.contract.accounts.templates.delete(
            accountId: self.accountId,
            templateId: self.templateId,
            templatePart: self.templatePart,
            DocusignEsignatureContracts2.Accounts.Templates.Request.Delete(
                endPosition: endPosition,
                groups: groups,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                startPosition: startPosition,
                totalSetSize: totalSetSize
            )
        )
    }
}
