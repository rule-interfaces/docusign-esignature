import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandRequest: Hashable, Sendable, JSON.Coded {
        @Named("brandId")
        public var brandId: String?

        public init(brandId: String? = nil) {
            self.brandId = brandId
        }
    }
}
