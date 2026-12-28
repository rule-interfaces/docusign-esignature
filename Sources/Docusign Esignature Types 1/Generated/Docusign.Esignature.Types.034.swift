import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectFailureResults: Hashable, Sendable, JSON.Coded {
        @Named("retryQueue")
        public var retryQueue: [Docusign.Esignature.ConnectFailureResult]?

        public init(retryQueue: [Docusign.Esignature.ConnectFailureResult]? = nil) {
            self.retryQueue = retryQueue
        }
    }
}
