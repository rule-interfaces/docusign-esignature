import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PathExtendedElement: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        @Named("typeName")
        public var typeName: String?

        public init(name: String? = nil, type: String? = nil, typeName: String? = nil) {
            self.name = name
            self.type = type
            self.typeName = typeName
        }
    }
}
