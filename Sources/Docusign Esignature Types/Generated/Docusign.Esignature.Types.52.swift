import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupBrands: Hashable, Sendable, JSON.Coded {
        @Named("recipientBrandIdDefault")
        public var recipientBrandIdDefault: String?
        @Named("senderBrandIdDefault")
        public var senderBrandIdDefault: String?
        @Named("brandOptions")
        public var brandOptions: [Docusign.Esignature.Brand]?

        public init(recipientBrandIdDefault: String? = nil, senderBrandIdDefault: String? = nil, brandOptions: [Docusign.Esignature.Brand]? = nil) {
            self.recipientBrandIdDefault = recipientBrandIdDefault
            self.senderBrandIdDefault = senderBrandIdDefault
            self.brandOptions = brandOptions
        }
    }
}
