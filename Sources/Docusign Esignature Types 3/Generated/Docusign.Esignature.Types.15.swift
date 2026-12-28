import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountIdentityVerificationResponse: Hashable, Sendable, JSON.Coded {
        @Named("identityVerification")
        public var identityVerification: [Docusign.Esignature.AccountIdentityVerificationWorkflow]?

        public init(identityVerification: [Docusign.Esignature.AccountIdentityVerificationWorkflow]? = nil) {
            self.identityVerification = identityVerification
        }
    }
}
