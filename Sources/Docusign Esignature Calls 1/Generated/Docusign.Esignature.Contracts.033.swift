import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BillingInvoicesPastDue: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var billingInvoicesPastDue: Docusign.Esignature.Path.Account.BillingInvoicesPastDue { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingInvoicesPastDue {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingInvoicesSummary {
        try await self.contract.accounts.billingInvoicesPastDue.get(accountId: self.accountId)
    }
}
