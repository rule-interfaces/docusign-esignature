import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMethod: Hashable, Sendable, JSON.Coded {
        @Named("authenticationType")
        public var authenticationType: String?
        @Named("lastProvider")
        public var lastProvider: String?
        @Named("lastTimestamp")
        public var lastTimestamp: String?
        @Named("totalCount")
        public var totalCount: String?

        public init(authenticationType: String? = nil, lastProvider: String? = nil, lastTimestamp: String? = nil, totalCount: String? = nil) {
            self.authenticationType = authenticationType
            self.lastProvider = lastProvider
            self.lastTimestamp = lastTimestamp
            self.totalCount = totalCount
        }
    }
}
