import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Province: Hashable, Sendable, JSON.Coded {
        @Named("isoCode")
        public var isoCode: String?
        public var name: String?

        public init(isoCode: String? = nil, name: String? = nil) {
            self.isoCode = isoCode
            self.name = name
        }
    }
}
