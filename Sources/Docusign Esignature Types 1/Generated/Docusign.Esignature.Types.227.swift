import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingDiscount: Hashable, Sendable, JSON.Coded {
        @Named("beginQuantity")
        public var beginQuantity: String?
        public var discount: String?
        @Named("endQuantity")
        public var endQuantity: String?

        public init(beginQuantity: String? = nil, discount: String? = nil, endQuantity: String? = nil) {
            self.beginQuantity = beginQuantity
            self.discount = discount
            self.endQuantity = endQuantity
        }
    }
}
