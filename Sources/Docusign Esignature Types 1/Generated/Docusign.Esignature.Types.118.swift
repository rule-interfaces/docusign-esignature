import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageHistory: Hashable, Sendable, JSON.Coded {
        @Named("lastSentDateTime")
        public var lastSentDateTime: String?
        @Named("lastSignedDateTime")
        public var lastSignedDateTime: String?
        @Named("sentCount")
        public var sentCount: String?
        @Named("signedCount")
        public var signedCount: String?

        public init(lastSentDateTime: String? = nil, lastSignedDateTime: String? = nil, sentCount: String? = nil, signedCount: String? = nil) {
            self.lastSentDateTime = lastSentDateTime
            self.lastSignedDateTime = lastSignedDateTime
            self.sentCount = sentCount
            self.signedCount = signedCount
        }
    }
}
