import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.BillingPlan {
    public struct Downgrade: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.BillingPlan {
    public var downgrade: Docusign.Esignature.Path.Account.BillingPlan.Downgrade { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingPlan.Downgrade {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DowngradeRequestBillingInfoResponse {
        try await self.contract.accounts.billingPlan.downgrade.get(accountId: self.accountId)
    }

    public func update(
        downgradeEventType: String? = nil,
        planInformation: Docusign.Esignature.PlanInformation? = nil,
        promoCode: String? = nil,
        saleDiscount: String? = nil,
        saleDiscountPeriods: String? = nil,
        saleDiscountType: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DowngradePlanUpdateResponse {
        try await self.contract.accounts.billingPlan.downgrade.update(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Request.Update(
                downgradeEventType: downgradeEventType,
                planInformation: planInformation,
                promoCode: promoCode,
                saleDiscount: saleDiscount,
                saleDiscountPeriods: saleDiscountPeriods,
                saleDiscountType: saleDiscountType
            )
        )
    }
}
