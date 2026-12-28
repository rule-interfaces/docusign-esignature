import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentLineItem: Hashable, Sendable, JSON.Coded {
        @Named("amountReference")
        public var amountReference: String?
        public var description: String?
        @Named("itemCode")
        public var itemCode: String?
        public var name: String?

        public init(amountReference: String? = nil, description: String? = nil, itemCode: String? = nil, name: String? = nil) {
            self.amountReference = amountReference
            self.description = description
            self.itemCode = itemCode
            self.name = name
        }
    }
}
