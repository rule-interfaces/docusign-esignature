import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSignatureProviderOption: Hashable, Sendable, JSON.Coded {
        @Named("signatureProviderOptionDisplayName")
        public var signatureProviderOptionDisplayName: String?
        @Named("signatureProviderOptionHintOverrideValue")
        public var signatureProviderOptionHintOverrideValue: String?
        @Named("signatureProviderOptionId")
        public var signatureProviderOptionId: String?
        @Named("signatureProviderOptionName")
        public var signatureProviderOptionName: String?
        @Named("signatureProviderOptionRegexValidationPattern")
        public var signatureProviderOptionRegexValidationPattern: String?

        public init(
            signatureProviderOptionDisplayName: String? = nil,
            signatureProviderOptionHintOverrideValue: String? = nil,
            signatureProviderOptionId: String? = nil,
            signatureProviderOptionName: String? = nil,
            signatureProviderOptionRegexValidationPattern: String? = nil
        ) {
            self.signatureProviderOptionDisplayName = signatureProviderOptionDisplayName
            self.signatureProviderOptionHintOverrideValue = signatureProviderOptionHintOverrideValue
            self.signatureProviderOptionId = signatureProviderOptionId
            self.signatureProviderOptionName = signatureProviderOptionName
            self.signatureProviderOptionRegexValidationPattern = signatureProviderOptionRegexValidationPattern
        }
    }
}
