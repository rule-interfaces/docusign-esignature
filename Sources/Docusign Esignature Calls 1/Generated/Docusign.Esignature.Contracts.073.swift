import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account.Powerforms {
    public struct Senders: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Powerforms {
    public var senders: Docusign.Esignature.Path.Account.Powerforms.Senders { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Powerforms.Senders {
    public func list(startPosition: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerFormSendersResponse {
        try await self.contract.accounts.powerforms.senders.list(accountId: self.accountId, DocusignEsignatureContracts2.Accounts.Powerforms.Senders.Request.ListQuery(startPosition: startPosition))
    }
}
