import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountBrands: Hashable, Sendable, JSON.Coded {
        public var brands: [Docusign.Esignature.Brand]?
        @Named("recipientBrandIdDefault")
        public var recipientBrandIdDefault: String?
        @Named("senderBrandIdDefault")
        public var senderBrandIdDefault: String?

        public init(brands: [Docusign.Esignature.Brand]? = nil, recipientBrandIdDefault: String? = nil, senderBrandIdDefault: String? = nil) {
            self.brands = brands
            self.recipientBrandIdDefault = recipientBrandIdDefault
            self.senderBrandIdDefault = senderBrandIdDefault
        }
    }
}
