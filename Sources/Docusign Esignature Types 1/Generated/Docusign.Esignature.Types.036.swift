import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectEventData: Hashable, Sendable, JSON.Coded {
        public var format: String?
        @Named("includeData")
        public var includeData: [String]?
        public var version: String?

        public init(format: String? = nil, includeData: [String]? = nil, version: String? = nil) {
            self.format = format
            self.includeData = includeData
            self.version = version
        }
    }
}
