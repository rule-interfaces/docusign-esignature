import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BillingInvoices: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var billingInvoices: Docusign.Esignature.Path.Account.BillingInvoices { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingInvoices {
    public func list(fromDate: String? = nil, toDate: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingInvoicesResponse {
        try await self.contract.accounts.billingInvoices.list(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.BillingInvoices.Request.ListQuery(fromDate: fromDate, toDate: toDate))
    }
}
