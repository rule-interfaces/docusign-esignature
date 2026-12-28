import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurrencyFeatureSetPrice: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("currencySymbol")
        public var currencySymbol: String?
        @Named("envelopeFee")
        public var envelopeFee: String?
        @Named("fixedFee")
        public var fixedFee: String?
        @Named("seatFee")
        public var seatFee: String?

        public init(currencyCode: String? = nil, currencySymbol: String? = nil, envelopeFee: String? = nil, fixedFee: String? = nil, seatFee: String? = nil) {
            self.currencyCode = currencyCode
            self.currencySymbol = currencySymbol
            self.envelopeFee = envelopeFee
            self.fixedFee = fixedFee
            self.seatFee = seatFee
        }
    }
}
