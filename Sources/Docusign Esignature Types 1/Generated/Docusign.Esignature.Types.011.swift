import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppStoreReceipt: Hashable, Sendable, JSON.Coded {
        @Named("downgradeProductId")
        public var downgradeProductId: String?
        @Named("isDowngradeCancellation")
        public var isDowngradeCancellation: String?
        @Named("productId")
        public var productId: String?
        @Named("receiptData")
        public var receiptData: String?

        public init(downgradeProductId: String? = nil, isDowngradeCancellation: String? = nil, productId: String? = nil, receiptData: String? = nil) {
            self.downgradeProductId = downgradeProductId
            self.isDowngradeCancellation = isDowngradeCancellation
            self.productId = productId
            self.receiptData = receiptData
        }
    }
}
