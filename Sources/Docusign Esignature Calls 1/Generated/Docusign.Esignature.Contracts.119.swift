import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct Contact: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let contactId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func contact(_ contactId: String) -> Docusign.Esignature.Path.Account.Contact { .init(contract: contract, accountId: accountId, contactId: contactId) }
}

extension Docusign.Esignature.Path.Account.Contact {
    public func get(cloudProvider: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactGetResponse {
        try await self.contract.accounts.contacts.get(
            accountId: self.accountId,
            contactId: self.contactId,
            DocusignEsignatureContracts1.Accounts.Contacts.Request.GetQuery(cloudProvider: cloudProvider)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse {
        try await self.contract.accounts.contacts.delete(accountId: self.accountId, contactId: self.contactId)
    }
}
