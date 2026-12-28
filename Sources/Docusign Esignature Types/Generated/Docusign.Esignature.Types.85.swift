import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserPasswordRules: Hashable, Sendable, JSON.Coded {
        @Named("passwordRules")
        public var passwordRules: Docusign.Esignature.AccountPasswordRules?
        @Named("userId")
        public var userId: String?

        public init(passwordRules: Docusign.Esignature.AccountPasswordRules? = nil, userId: String? = nil) {
            self.passwordRules = passwordRules
            self.userId = userId
        }
    }
}
