import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BillingPayments: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var billingPayments: Docusign.Esignature.Path.Account.BillingPayments { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingPayments {
    public func list(fromDate: String? = nil, toDate: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPaymentsResponse {
        try await self.contract.accounts.billingPayments.list(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.BillingPayments.Request.ListQuery(fromDate: fromDate, toDate: toDate))
    }

    public func create(paymentAmount: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPaymentResponse {
        try await self.contract.accounts.billingPayments.create(accountId: self.accountId, DocusignEsignatureContracts1.Accounts.BillingPayments.Request.Create(paymentAmount: paymentAmount))
    }
}
