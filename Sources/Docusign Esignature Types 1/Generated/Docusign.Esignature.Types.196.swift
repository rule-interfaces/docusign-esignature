public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialAuthentication: Hashable, Sendable, JSON.Coded {
        public var authentication: String?

        public init(authentication: String? = nil) {
            self.authentication = authentication
        }
    }
}
