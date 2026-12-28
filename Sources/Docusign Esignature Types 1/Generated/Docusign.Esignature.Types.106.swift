public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PropertyMetadata: Hashable, Sendable, JSON.Coded {
        public var options: [String]?
        public var rights: String?

        public init(options: [String]? = nil, rights: String? = nil) {
            self.options = options
            self.rights = rights
        }
    }
}
