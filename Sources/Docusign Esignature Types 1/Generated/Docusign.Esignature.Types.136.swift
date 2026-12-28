import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingCharge: Hashable, Sendable, JSON.Coded {
        @Named("allowedQuantity")
        public var allowedQuantity: String?
        public var blocked: String?
        @Named("chargeName")
        public var chargeName: String?
        @Named("chargeType")
        public var chargeType: String?
        @Named("chargeUnitOfMeasure")
        public var chargeUnitOfMeasure: String?
        public var discounts: [Docusign.Esignature.BillingDiscount]?
        @Named("firstEffectiveDate")
        public var firstEffectiveDate: String?
        @Named("includedQuantity")
        public var includedQuantity: String?
        @Named("incrementalQuantity")
        public var incrementalQuantity: String?
        @Named("lastEffectiveDate")
        public var lastEffectiveDate: String?
        public var prices: [Docusign.Esignature.BillingPrice]?
        @Named("unitPrice")
        public var unitPrice: String?
        @Named("usedQuantity")
        public var usedQuantity: String?

        public init(
            allowedQuantity: String? = nil,
            blocked: String? = nil,
            chargeName: String? = nil,
            chargeType: String? = nil,
            chargeUnitOfMeasure: String? = nil,
            discounts: [Docusign.Esignature.BillingDiscount]? = nil,
            firstEffectiveDate: String? = nil,
            includedQuantity: String? = nil,
            incrementalQuantity: String? = nil,
            lastEffectiveDate: String? = nil,
            prices: [Docusign.Esignature.BillingPrice]? = nil,
            unitPrice: String? = nil,
            usedQuantity: String? = nil
        ) {
            self.allowedQuantity = allowedQuantity
            self.blocked = blocked
            self.chargeName = chargeName
            self.chargeType = chargeType
            self.chargeUnitOfMeasure = chargeUnitOfMeasure
            self.discounts = discounts
            self.firstEffectiveDate = firstEffectiveDate
            self.includedQuantity = includedQuantity
            self.incrementalQuantity = incrementalQuantity
            self.lastEffectiveDate = lastEffectiveDate
            self.prices = prices
            self.unitPrice = unitPrice
            self.usedQuantity = usedQuantity
        }
    }
}
