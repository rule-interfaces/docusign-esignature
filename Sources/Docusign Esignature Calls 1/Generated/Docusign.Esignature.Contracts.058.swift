import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct ConsumerDisclosure: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var consumerDisclosure: Docusign.Esignature.Path.Account.ConsumerDisclosure { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.ConsumerDisclosure {
    public func get(langCode: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountConsumerDisclosures {
        try await self.contract.accounts.consumerDisclosure.get(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.GetAccountIdQuery(langCode: langCode))
    }
}
