import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSignatureProviders: Hashable, Sendable, JSON.Coded {
        @Named("signatureProviders")
        public var signatureProviders: [Docusign.Esignature.AccountSignatureProvider]?

        public init(signatureProviders: [Docusign.Esignature.AccountSignatureProvider]? = nil) {
            self.signatureProviders = signatureProviders
        }
    }
}
