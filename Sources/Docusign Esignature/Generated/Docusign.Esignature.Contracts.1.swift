public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path {
    public struct BillingPlan: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let billingPlanId: String
    }
}

extension Docusign.Esignature.Path {
    public func billingPlan(_ billingPlanId: String) -> Docusign.Esignature.Path.BillingPlan { .init(contract: contract, billingPlanId: billingPlanId) }
}

extension Docusign.Esignature.Path.BillingPlan {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPlanResponse { try await self.contract.billingPlans.get(billingPlanId: self.billingPlanId) }
}
