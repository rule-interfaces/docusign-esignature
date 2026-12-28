import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Money: Hashable, Sendable, JSON.Coded {
        @Named("amountInBaseUnit")
        public var amountInBaseUnit: String?
        public var currency: String?
        @Named("displayAmount")
        public var displayAmount: String?

        public init(amountInBaseUnit: String? = nil, currency: String? = nil, displayAmount: String? = nil) {
            self.amountInBaseUnit = amountInBaseUnit
            self.currency = currency
            self.displayAmount = displayAmount
        }
    }
}
