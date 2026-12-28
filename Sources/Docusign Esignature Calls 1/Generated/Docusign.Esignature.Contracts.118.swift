public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct ConsumerDisclosureStep: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let langCode: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func consumerDisclosure(_ langCode: String) -> Docusign.Esignature.Path.Account.ConsumerDisclosureStep { .init(contract: contract, accountId: accountId, langCode: langCode) }
}

extension Docusign.Esignature.Path.Account.ConsumerDisclosureStep {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountConsumerDisclosures {
        try await self.contract.accounts.consumerDisclosure.get(accountId: self.accountId, langCode: self.langCode)
    }

    public func update(
        _ query: DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConsumerDisclosure {
        try await self.contract.accounts.consumerDisclosure.update(accountId: self.accountId, langCode: self.langCode, query, request)
    }
}
