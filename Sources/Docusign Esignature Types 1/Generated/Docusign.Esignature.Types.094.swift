import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdCheckConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("authSteps")
        public var authSteps: [Docusign.Esignature.IdCheckSecurityStep]?
        @Named("isDefault")
        public var isDefault: String?
        public var name: String?

        public init(authSteps: [Docusign.Esignature.IdCheckSecurityStep]? = nil, isDefault: String? = nil, name: String? = nil) {
            self.authSteps = authSteps
            self.isDefault = isDefault
            self.name = name
        }
    }
}
