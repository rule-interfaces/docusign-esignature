import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSignatureProvider: Hashable, Sendable, JSON.Coded {
        @Named("isRequired")
        public var isRequired: String?
        public var priority: String?
        @Named("signatureProviderDisplayName")
        public var signatureProviderDisplayName: String?
        @Named("signatureProviderId")
        public var signatureProviderId: String?
        @Named("signatureProviderName")
        public var signatureProviderName: String?
        @Named("signatureProviderOptionsMetadata")
        public var signatureProviderOptionsMetadata: [Docusign.Esignature.AccountSignatureProviderOption]?
        @Named("signatureProviderRequiredOptions")
        public var signatureProviderRequiredOptions: [Docusign.Esignature.SignatureProviderRequiredOption]?

        public init(
            isRequired: String? = nil,
            priority: String? = nil,
            signatureProviderDisplayName: String? = nil,
            signatureProviderId: String? = nil,
            signatureProviderName: String? = nil,
            signatureProviderOptionsMetadata: [Docusign.Esignature.AccountSignatureProviderOption]? = nil,
            signatureProviderRequiredOptions: [Docusign.Esignature.SignatureProviderRequiredOption]? = nil
        ) {
            self.isRequired = isRequired
            self.priority = priority
            self.signatureProviderDisplayName = signatureProviderDisplayName
            self.signatureProviderId = signatureProviderId
            self.signatureProviderName = signatureProviderName
            self.signatureProviderOptionsMetadata = signatureProviderOptionsMetadata
            self.signatureProviderRequiredOptions = signatureProviderRequiredOptions
        }
    }
}
