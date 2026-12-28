import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppStoreProduct: Hashable, Sendable, JSON.Coded {
        @Named("marketPlace")
        public var marketPlace: String?
        @Named("productId")
        public var productId: String?

        public init(marketPlace: String? = nil, productId: String? = nil) {
            self.marketPlace = marketPlace
            self.productId = productId
        }
    }
}
