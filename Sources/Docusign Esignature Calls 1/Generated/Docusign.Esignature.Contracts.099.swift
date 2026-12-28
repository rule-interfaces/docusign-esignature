import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BillingInvoice: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let invoiceId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func billingInvoice(_ invoiceId: String) -> Docusign.Esignature.Path.Account.BillingInvoice { .init(contract: contract, accountId: accountId, invoiceId: invoiceId) }
}

extension Docusign.Esignature.Path.Account.BillingInvoice {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingInvoice {
        try await self.contract.accounts.billingInvoices.get(accountId: self.accountId, invoiceId: self.invoiceId)
    }
}
