import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBillingPlan: Hashable, Sendable, JSON.Coded {
        @Named("addOns")
        public var addOns: [Docusign.Esignature.AddOn]?
        @Named("appStoreReceiptExpirationDate")
        public var appStoreReceiptExpirationDate: String?
        @Named("appStoreReceiptPurchaseDate")
        public var appStoreReceiptPurchaseDate: String?
        @Named("canCancelRenewal")
        public var canCancelRenewal: String?
        @Named("canUpgrade")
        public var canUpgrade: String?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("downgradePlanInformation")
        public var downgradePlanInformation: Docusign.Esignature.DowngradePlanUpdateResponse?
        @Named("enableSupport")
        public var enableSupport: String?
        @Named("includedSeats")
        public var includedSeats: String?
        @Named("incrementalSeats")
        public var incrementalSeats: String?
        @Named("isDowngrade")
        public var isDowngrade: String?
        @Named("notificationType")
        public var notificationType: String?
        @Named("otherDiscountPercent")
        public var otherDiscountPercent: String?
        @Named("paymentCycle")
        public var paymentCycle: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("perSeatPrice")
        public var perSeatPrice: String?
        @Named("planClassification")
        public var planClassification: String?
        @Named("planFeatureSets")
        public var planFeatureSets: [Docusign.Esignature.FeatureSet]?
        @Named("planId")
        public var planId: String?
        @Named("planName")
        public var planName: String?
        @Named("planStartDate")
        public var planStartDate: String?
        @Named("productId")
        public var productId: String?
        @Named("renewalDate")
        public var renewalDate: String?
        @Named("renewalStatus")
        public var renewalStatus: String?
        @Named("seatDiscounts")
        public var seatDiscounts: [Docusign.Esignature.SeatDiscount]?
        @Named("subscriptionStartDate")
        public var subscriptionStartDate: String?
        @Named("supportIncidentFee")
        public var supportIncidentFee: String?
        @Named("supportPlanFee")
        public var supportPlanFee: String?
        @Named("taxExemptId")
        public var taxExemptId: String?

        @inline(never)
        public init(
            addOns: [Docusign.Esignature.AddOn]? = nil,
            appStoreReceiptExpirationDate: String? = nil,
            appStoreReceiptPurchaseDate: String? = nil,
            canCancelRenewal: String? = nil,
            canUpgrade: String? = nil,
            currencyCode: String? = nil,
            downgradePlanInformation: Docusign.Esignature.DowngradePlanUpdateResponse? = nil,
            enableSupport: String? = nil,
            includedSeats: String? = nil,
            incrementalSeats: String? = nil,
            isDowngrade: String? = nil,
            notificationType: String? = nil,
            otherDiscountPercent: String? = nil,
            paymentCycle: String? = nil,
            paymentMethod: String? = nil,
            perSeatPrice: String? = nil,
            planClassification: String? = nil,
            planFeatureSets: [Docusign.Esignature.FeatureSet]? = nil,
            planId: String? = nil,
            planName: String? = nil,
            planStartDate: String? = nil,
            productId: String? = nil,
            renewalDate: String? = nil,
            renewalStatus: String? = nil,
            seatDiscounts: [Docusign.Esignature.SeatDiscount]? = nil,
            subscriptionStartDate: String? = nil,
            supportIncidentFee: String? = nil,
            supportPlanFee: String? = nil,
            taxExemptId: String? = nil
        ) {
            self.addOns = addOns
            self.appStoreReceiptExpirationDate = appStoreReceiptExpirationDate
            self.appStoreReceiptPurchaseDate = appStoreReceiptPurchaseDate
            self.canCancelRenewal = canCancelRenewal
            self.canUpgrade = canUpgrade
            self.currencyCode = currencyCode
            self.downgradePlanInformation = downgradePlanInformation
            self.enableSupport = enableSupport
            self.includedSeats = includedSeats
            self.incrementalSeats = incrementalSeats
            self.isDowngrade = isDowngrade
            self.notificationType = notificationType
            self.otherDiscountPercent = otherDiscountPercent
            self.paymentCycle = paymentCycle
            self.paymentMethod = paymentMethod
            self.perSeatPrice = perSeatPrice
            self.planClassification = planClassification
            self.planFeatureSets = planFeatureSets
            self.planId = planId
            self.planName = planName
            self.planStartDate = planStartDate
            self.productId = productId
            self.renewalDate = renewalDate
            self.renewalStatus = renewalStatus
            self.seatDiscounts = seatDiscounts
            self.subscriptionStartDate = subscriptionStartDate
            self.supportIncidentFee = supportIncidentFee
            self.supportPlanFee = supportPlanFee
            self.taxExemptId = taxExemptId
        }
    }
}
