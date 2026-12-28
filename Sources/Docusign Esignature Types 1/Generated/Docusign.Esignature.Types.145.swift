import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlan: Hashable, Sendable, JSON.Coded {
        @Named("appStoreProducts")
        public var appStoreProducts: [Docusign.Esignature.AppStoreProduct]?
        @Named("currencyPlanPrices")
        public var currencyPlanPrices: [Docusign.Esignature.CurrencyPlanPrice]?
        @Named("enableSupport")
        public var enableSupport: String?
        @Named("includedSeats")
        public var includedSeats: String?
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
        @Named("seatDiscounts")
        public var seatDiscounts: [Docusign.Esignature.SeatDiscount]?
        @Named("supportIncidentFee")
        public var supportIncidentFee: String?
        @Named("supportPlanFee")
        public var supportPlanFee: String?

        public init(
            appStoreProducts: [Docusign.Esignature.AppStoreProduct]? = nil,
            currencyPlanPrices: [Docusign.Esignature.CurrencyPlanPrice]? = nil,
            enableSupport: String? = nil,
            includedSeats: String? = nil,
            otherDiscountPercent: String? = nil,
            paymentCycle: String? = nil,
            paymentMethod: String? = nil,
            perSeatPrice: String? = nil,
            planClassification: String? = nil,
            planFeatureSets: [Docusign.Esignature.FeatureSet]? = nil,
            planId: String? = nil,
            planName: String? = nil,
            seatDiscounts: [Docusign.Esignature.SeatDiscount]? = nil,
            supportIncidentFee: String? = nil,
            supportPlanFee: String? = nil
        ) {
            self.appStoreProducts = appStoreProducts
            self.currencyPlanPrices = currencyPlanPrices
            self.enableSupport = enableSupport
            self.includedSeats = includedSeats
            self.otherDiscountPercent = otherDiscountPercent
            self.paymentCycle = paymentCycle
            self.paymentMethod = paymentMethod
            self.perSeatPrice = perSeatPrice
            self.planClassification = planClassification
            self.planFeatureSets = planFeatureSets
            self.planId = planId
            self.planName = planName
            self.seatDiscounts = seatDiscounts
            self.supportIncidentFee = supportIncidentFee
            self.supportPlanFee = supportPlanFee
        }
    }
}
