import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BillingCharges: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var billingCharges: Docusign.Esignature.Path.Account.BillingCharges { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingCharges {
    public func list(includeCharges: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingChargeResponse {
        try await self.contract.accounts.billingCharges.list(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.BillingCharges.Request.ListQuery(includeCharges: includeCharges))
    }
}
