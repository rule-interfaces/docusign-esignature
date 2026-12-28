import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdCheckSecurityStep: Hashable, Sendable, JSON.Coded {
        @Named("authType")
        public var authType: String?

        public init(authType: String? = nil) {
            self.authType = authType
        }
    }
}
