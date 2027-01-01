import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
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
        previewBillingPlan: String? = nil,
        appStoreReceipt: Docusign.Esignature.AppStoreReceipt? = nil,
        billingAddress: Docusign.Esignature.AccountAddress? = nil,
        creditCardInformation: Docusign.Esignature.CreditCardInformation? = nil,
        directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation? = nil,
        downgradeReason: String? = nil,
        enablePreAuth: String? = nil,
        enableSupport: String? = nil,
        includedSeats: String? = nil,
        incrementalSeats: String? = nil,
        paymentMethod: String? = nil,
        paymentProcessor: String? = nil,
        paymentProcessorInformation: Docusign.Esignature.PaymentProcessorInformation? = nil,
        planInformation: Docusign.Esignature.PlanInformation? = nil,
        processPayment: String? = nil,
        referralInformation: Docusign.Esignature.ReferralInformation? = nil,
        renewalStatus: String? = nil,
        saleDiscountAmount: String? = nil,
        saleDiscountFixedAmount: String? = nil,
        saleDiscountPercent: String? = nil,
        saleDiscountPeriods: String? = nil,
        saleDiscountSeatPriceOverride: String? = nil,
        taxExemptId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPlanUpdateResponse {
        try await self.contract.accounts.billingPlan.update(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.BillingPlan.Request.UpdateQuery(previewBillingPlan: previewBillingPlan),
            DocusignEsignatureContracts1.Accounts.BillingPlan.Request.Update(
                appStoreReceipt: appStoreReceipt,
                billingAddress: billingAddress,
                creditCardInformation: creditCardInformation,
                directDebitProcessorInformation: directDebitProcessorInformation,
                downgradeReason: downgradeReason,
                enablePreAuth: enablePreAuth,
                enableSupport: enableSupport,
                includedSeats: includedSeats,
                incrementalSeats: incrementalSeats,
                paymentMethod: paymentMethod,
                paymentProcessor: paymentProcessor,
                paymentProcessorInformation: paymentProcessorInformation,
                planInformation: planInformation,
                processPayment: processPayment,
                referralInformation: referralInformation,
                renewalStatus: renewalStatus,
                saleDiscountAmount: saleDiscountAmount,
                saleDiscountFixedAmount: saleDiscountFixedAmount,
                saleDiscountPercent: saleDiscountPercent,
                saleDiscountPeriods: saleDiscountPeriods,
                saleDiscountSeatPriceOverride: saleDiscountSeatPriceOverride,
                taxExemptId: taxExemptId
            )
        )
    }
}
