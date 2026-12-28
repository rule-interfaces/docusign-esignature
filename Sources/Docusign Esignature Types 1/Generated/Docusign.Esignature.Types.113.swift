public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizationsDeleteResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Docusign.Esignature.UserAuthorizationIdWithStatus]?

        public init(results: [Docusign.Esignature.UserAuthorizationIdWithStatus]? = nil) {
            self.results = results
        }
    }
}
