import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowngradePlanUpdateResponse: Hashable, Sendable, JSON.Coded {
        @Named("accountPaymentMethod")
        public var accountPaymentMethod: String?
        @Named("discountApplied")
        public var discountApplied: String?
        @Named("downgradeEffectiveDate")
        public var downgradeEffectiveDate: String?
        @Named("downgradePaymentCycle")
        public var downgradePaymentCycle: String?
        @Named("downgradePlanId")
        public var downgradePlanId: String?
        @Named("downgradePlanName")
        public var downgradePlanName: String?
        @Named("downgradeRequestStatus")
        public var downgradeRequestStatus: String?
        public var message: String?
        @Named("productId")
        public var productId: String?
        @Named("promoCode")
        public var promoCode: String?
        @Named("saleDiscount")
        public var saleDiscount: String?
        @Named("saleDiscountPeriods")
        public var saleDiscountPeriods: String?
        @Named("saleDiscountType")
        public var saleDiscountType: String?

        public init(
            accountPaymentMethod: String? = nil,
            discountApplied: String? = nil,
            downgradeEffectiveDate: String? = nil,
            downgradePaymentCycle: String? = nil,
            downgradePlanId: String? = nil,
            downgradePlanName: String? = nil,
            downgradeRequestStatus: String? = nil,
            message: String? = nil,
            productId: String? = nil,
            promoCode: String? = nil,
            saleDiscount: String? = nil,
            saleDiscountPeriods: String? = nil,
            saleDiscountType: String? = nil
        ) {
            self.accountPaymentMethod = accountPaymentMethod
            self.discountApplied = discountApplied
            self.downgradeEffectiveDate = downgradeEffectiveDate
            self.downgradePaymentCycle = downgradePaymentCycle
            self.downgradePlanId = downgradePlanId
            self.downgradePlanName = downgradePlanName
            self.downgradeRequestStatus = downgradeRequestStatus
            self.message = message
            self.productId = productId
            self.promoCode = promoCode
            self.saleDiscount = saleDiscount
            self.saleDiscountPeriods = saleDiscountPeriods
            self.saleDiscountType = saleDiscountType
        }
    }
}
