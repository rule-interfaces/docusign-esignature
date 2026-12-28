import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureType: Hashable, Sendable, JSON.Coded {
        @Named("isDefault")
        public var isDefault: String?
        public var type: String?

        public init(isDefault: String? = nil, type: String? = nil) {
            self.isDefault = isDefault
            self.type = type
        }
    }
}
