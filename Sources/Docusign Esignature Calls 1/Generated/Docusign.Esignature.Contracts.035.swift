public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct BillingPlan: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var billingPlan: Docusign.Esignature.Path.Account.BillingPlan { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingPlan {
    public func get(
        includeCreditCardInformation: String? = nil,
        includeDowngradeInformation: String? = nil,
        includeMetadata: String? = nil,
        includeSuccessorPlans: String? = nil,
        includeTaxExemptId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBillingPlanResponse {
        try await self.contract.accounts.billingPlan.get(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.BillingPlan.Request.GetQuery(
                includeCreditCardInformation: includeCreditCardInformation,
                includeDowngradeInformation: includeDowngradeInformation,
                includeMetadata: includeMetadata,
                includeSuccessorPlans: includeSuccessorPlans,
                includeTaxExemptId: includeTaxExemptId
            )
        )
    }

    public func update(
        _ query: DocusignEsignatureContracts1.Accounts.BillingPlan.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.BillingPlan.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPlanUpdateResponse {
        try await self.contract.accounts.billingPlan.update(accountId: self.accountId, query, request)
    }
}
