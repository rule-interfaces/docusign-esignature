import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceVersion: Hashable, Sendable, JSON.Coded {
        public var version: String?
        @Named("versionUrl")
        public var versionUrl: String?

        public init(version: String? = nil, versionUrl: String? = nil) {
            self.version = version
            self.versionUrl = versionUrl
        }
    }
}
