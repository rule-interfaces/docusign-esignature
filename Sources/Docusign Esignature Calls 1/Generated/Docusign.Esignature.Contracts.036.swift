import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.BillingPlan {
    public struct CreditCard: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.BillingPlan {
    public var creditCard: Docusign.Esignature.Path.Account.BillingPlan.CreditCard { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingPlan.CreditCard {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CreditCardInformation { try await self.contract.accounts.billingPlan.creditCard.get(accountId: self.accountId) }
}
