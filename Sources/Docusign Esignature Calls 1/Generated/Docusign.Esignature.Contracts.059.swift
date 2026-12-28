import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account {
    public struct Contacts: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var contacts: Docusign.Esignature.Path.Account.Contacts { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Contacts {
    public func create(contactList: [Docusign.Esignature.Contact]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse {
        try await self.contract.accounts.contacts.create(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.Contacts.Request.Create(contactList: contactList))
    }

    public func update(contactList: [Docusign.Esignature.Contact]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse {
        try await self.contract.accounts.contacts.update(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.Contacts.Request.Update(contactList: contactList))
    }

    public func delete(contactList: [Docusign.Esignature.Contact]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ContactUpdateResponse {
        try await self.contract.accounts.contacts.delete(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.Contacts.Request.DeleteAccountIdRequest(contactList: contactList))
    }
}
