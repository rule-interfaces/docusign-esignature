public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizationsResponse: Hashable, Sendable, JSON.Coded {
        public var results: [Docusign.Esignature.UserAuthorizationWithStatus]?

        public init(results: [Docusign.Esignature.UserAuthorizationWithStatus]? = nil) {
            self.results = results
        }
    }
}
