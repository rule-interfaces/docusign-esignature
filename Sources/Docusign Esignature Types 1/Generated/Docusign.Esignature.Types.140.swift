import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureSet: Hashable, Sendable, JSON.Coded {
        @Named("currencyFeatureSetPrices")
        public var currencyFeatureSetPrices: [Docusign.Esignature.CurrencyFeatureSetPrice]?
        @Named("envelopeFee")
        public var envelopeFee: String?
        @Named("featureSetId")
        public var featureSetId: String?
        @Named("fixedFee")
        public var fixedFee: String?
        @Named("is21CFRPart11")
        public var is21CfrPart11: String?
        @Named("isActive")
        public var isActive: String?
        @Named("isEnabled")
        public var isEnabled: String?
        public var name: String?
        @Named("seatFee")
        public var seatFee: String?

        public init(
            currencyFeatureSetPrices: [Docusign.Esignature.CurrencyFeatureSetPrice]? = nil,
            envelopeFee: String? = nil,
            featureSetId: String? = nil,
            fixedFee: String? = nil,
            is21CfrPart11: String? = nil,
            isActive: String? = nil,
            isEnabled: String? = nil,
            name: String? = nil,
            seatFee: String? = nil
        ) {
            self.currencyFeatureSetPrices = currencyFeatureSetPrices
            self.envelopeFee = envelopeFee
            self.featureSetId = featureSetId
            self.fixedFee = fixedFee
            self.is21CfrPart11 = is21CfrPart11
            self.isActive = isActive
            self.isEnabled = isEnabled
            self.name = name
            self.seatFee = seatFee
        }
    }
}
