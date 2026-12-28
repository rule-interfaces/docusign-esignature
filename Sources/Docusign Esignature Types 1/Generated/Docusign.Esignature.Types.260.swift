import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureProviderRequiredOption: Hashable, Sendable, JSON.Coded {
        @Named("requiredSignatureProviderOptionIds")
        public var requiredSignatureProviderOptionIds: [String]?
        @Named("signerType")
        public var signerType: String?

        public init(requiredSignatureProviderOptionIds: [String]? = nil, signerType: String? = nil) {
            self.requiredSignatureProviderOptionIds = requiredSignatureProviderOptionIds
            self.signerType = signerType
        }
    }
}
