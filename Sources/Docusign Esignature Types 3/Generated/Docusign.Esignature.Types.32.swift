import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientSignatureProvider: Hashable, Sendable, JSON.Coded {
        @Named("sealDocumentsWithTabsOnly")
        public var sealDocumentsWithTabsOnly: String?
        @Named("sealName")
        public var sealName: String?
        @Named("signatureProviderName")
        public var signatureProviderName: String?
        @Named("signatureProviderNameMetadata")
        public var signatureProviderNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signatureProviderOptions")
        public var signatureProviderOptions: Docusign.Esignature.RecipientSignatureProviderOptions?

        public init(
            sealDocumentsWithTabsOnly: String? = nil,
            sealName: String? = nil,
            signatureProviderName: String? = nil,
            signatureProviderNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signatureProviderOptions: Docusign.Esignature.RecipientSignatureProviderOptions? = nil
        ) {
            self.sealDocumentsWithTabsOnly = sealDocumentsWithTabsOnly
            self.sealName = sealName
            self.signatureProviderName = signatureProviderName
            self.signatureProviderNameMetadata = signatureProviderNameMetadata
            self.signatureProviderOptions = signatureProviderOptions
        }
    }
}
