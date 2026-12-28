import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferralInformation: Hashable, Sendable, JSON.Coded {
        @Named("advertisementId")
        public var advertisementId: String?
        @Named("enableSupport")
        public var enableSupport: String?
        @Named("externalOrgId")
        public var externalOrgId: String?
        @Named("groupMemberId")
        public var groupMemberId: String?
        @Named("idType")
        public var idType: String?
        @Named("includedSeats")
        public var includedSeats: String?
        public var industry: String?
        @Named("planStartMonth")
        public var planStartMonth: String?
        @Named("promoCode")
        public var promoCode: String?
        @Named("publisherId")
        public var publisherId: String?
        @Named("referralCode")
        public var referralCode: String?
        @Named("referrerName")
        public var referrerName: String?
        @Named("saleDiscountAmount")
        public var saleDiscountAmount: String?
        @Named("saleDiscountFixedAmount")
        public var saleDiscountFixedAmount: String?
        @Named("saleDiscountPercent")
        public var saleDiscountPercent: String?
        @Named("saleDiscountPeriods")
        public var saleDiscountPeriods: String?
        @Named("saleDiscountSeatPriceOverride")
        public var saleDiscountSeatPriceOverride: String?
        @Named("shopperId")
        public var shopperId: String?

        public init(
            advertisementId: String? = nil,
            enableSupport: String? = nil,
            externalOrgId: String? = nil,
            groupMemberId: String? = nil,
            idType: String? = nil,
            includedSeats: String? = nil,
            industry: String? = nil,
            planStartMonth: String? = nil,
            promoCode: String? = nil,
            publisherId: String? = nil,
            referralCode: String? = nil,
            referrerName: String? = nil,
            saleDiscountAmount: String? = nil,
            saleDiscountFixedAmount: String? = nil,
            saleDiscountPercent: String? = nil,
            saleDiscountPeriods: String? = nil,
            saleDiscountSeatPriceOverride: String? = nil,
            shopperId: String? = nil
        ) {
            self.advertisementId = advertisementId
            self.enableSupport = enableSupport
            self.externalOrgId = externalOrgId
            self.groupMemberId = groupMemberId
            self.idType = idType
            self.includedSeats = includedSeats
            self.industry = industry
            self.planStartMonth = planStartMonth
            self.promoCode = promoCode
            self.publisherId = publisherId
            self.referralCode = referralCode
            self.referrerName = referrerName
            self.saleDiscountAmount = saleDiscountAmount
            self.saleDiscountFixedAmount = saleDiscountFixedAmount
            self.saleDiscountPercent = saleDiscountPercent
            self.saleDiscountPeriods = saleDiscountPeriods
            self.saleDiscountSeatPriceOverride = saleDiscountSeatPriceOverride
            self.shopperId = shopperId
        }
    }
}
