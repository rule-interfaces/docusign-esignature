import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct BillingPayment: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let paymentId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func billingPayment(_ paymentId: String) -> Docusign.Esignature.Path.Account.BillingPayment { .init(contract: contract, accountId: accountId, paymentId: paymentId) }
}

extension Docusign.Esignature.Path.Account.BillingPayment {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPaymentItem {
        try await self.contract.accounts.billingPayments.get(accountId: self.accountId, paymentId: self.paymentId)
    }
}
