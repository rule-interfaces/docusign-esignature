import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopePublishTransactionErrorRollup: Hashable, Sendable, JSON.Coded {
        public var count: String?
        @Named("errorType")
        public var errorType: String?

        public init(count: String? = nil, errorType: String? = nil) {
            self.count = count
            self.errorType = errorType
        }
    }
}
