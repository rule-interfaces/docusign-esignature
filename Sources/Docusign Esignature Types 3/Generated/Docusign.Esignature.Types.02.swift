import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBillingPlanResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingAddress")
        public var billingAddress: Docusign.Esignature.AccountAddress?
        @Named("billingAddressIsCreditCardAddress")
        public var billingAddressIsCreditCardAddress: String?
        @Named("billingPlan")
        public var billingPlan: Docusign.Esignature.AccountBillingPlan?
        @Named("creditCardInformation")
        public var creditCardInformation: Docusign.Esignature.CreditCardInformation?
        @Named("directDebitProcessorInformation")
        public var directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation?
        @Named("downgradePlanInformation")
        public var downgradePlanInformation: Docusign.Esignature.DowngradePlanUpdateResponse?
        @Named("downgradeRequestInformation")
        public var downgradeRequestInformation: Docusign.Esignature.DowngradeRequestInformation?
        @Named("entityInformation")
        public var entityInformation: Docusign.Esignature.BillingEntityInformationResponse?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("paymentProcessorInformation")
        public var paymentProcessorInformation: Docusign.Esignature.PaymentProcessorInformation?
        @Named("referralInformation")
        public var referralInformation: Docusign.Esignature.ReferralInformation?
        @Named("successorPlans")
        public var successorPlans: [Docusign.Esignature.BillingPlan]?
        @Named("taxExemptId")
        public var taxExemptId: String?

        @inline(never)
        public init(
            billingAddress: Docusign.Esignature.AccountAddress? = nil,
            billingAddressIsCreditCardAddress: String? = nil,
            billingPlan: Docusign.Esignature.AccountBillingPlan? = nil,
            creditCardInformation: Docusign.Esignature.CreditCardInformation? = nil,
            directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation? = nil,
            downgradePlanInformation: Docusign.Esignature.DowngradePlanUpdateResponse? = nil,
            downgradeRequestInformation: Docusign.Esignature.DowngradeRequestInformation? = nil,
            entityInformation: Docusign.Esignature.BillingEntityInformationResponse? = nil,
            paymentMethod: String? = nil,
            paymentProcessorInformation: Docusign.Esignature.PaymentProcessorInformation? = nil,
            referralInformation: Docusign.Esignature.ReferralInformation? = nil,
            successorPlans: [Docusign.Esignature.BillingPlan]? = nil,
            taxExemptId: String? = nil
        ) {
            self.billingAddress = billingAddress
            self.billingAddressIsCreditCardAddress = billingAddressIsCreditCardAddress
            self.billingPlan = billingPlan
            self.creditCardInformation = creditCardInformation
            self.directDebitProcessorInformation = directDebitProcessorInformation
            self.downgradePlanInformation = downgradePlanInformation
            self.downgradeRequestInformation = downgradeRequestInformation
            self.entityInformation = entityInformation
            self.paymentMethod = paymentMethod
            self.paymentProcessorInformation = paymentProcessorInformation
            self.referralInformation = referralInformation
            self.successorPlans = successorPlans
            self.taxExemptId = taxExemptId
        }
    }
}
