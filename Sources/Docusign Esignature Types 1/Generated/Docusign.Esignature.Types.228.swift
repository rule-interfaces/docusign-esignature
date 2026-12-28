import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPrice: Hashable, Sendable, JSON.Coded {
        @Named("beginQuantity")
        public var beginQuantity: String?
        @Named("endQuantity")
        public var endQuantity: String?
        @Named("unitPrice")
        public var unitPrice: String?

        public init(beginQuantity: String? = nil, endQuantity: String? = nil, unitPrice: String? = nil) {
            self.beginQuantity = beginQuantity
            self.endQuantity = endQuantity
            self.unitPrice = unitPrice
        }
    }
}
