import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Country: Hashable, Sendable, JSON.Coded {
        @Named("isoCode")
        public var isoCode: String?
        public var name: String?
        public var provinces: [Docusign.Esignature.Province]?
        @Named("provinceValidated")
        public var provinceValidated: String?

        public init(isoCode: String? = nil, name: String? = nil, provinces: [Docusign.Esignature.Province]? = nil, provinceValidated: String? = nil) {
            self.isoCode = isoCode
            self.name = name
            self.provinces = provinces
            self.provinceValidated = provinceValidated
        }
    }
}
