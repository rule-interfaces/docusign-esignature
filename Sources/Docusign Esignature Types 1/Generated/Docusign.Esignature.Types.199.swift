import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientSignatureInformation: Hashable, Sendable, JSON.Coded {
        @Named("fontStyle")
        public var fontStyle: String?
        @Named("signatureInitials")
        public var signatureInitials: String?
        @Named("signatureName")
        public var signatureName: String?

        public init(fontStyle: String? = nil, signatureInitials: String? = nil, signatureName: String? = nil) {
            self.fontStyle = fontStyle
            self.signatureInitials = signatureInitials
            self.signatureName = signatureName
        }
    }
}
