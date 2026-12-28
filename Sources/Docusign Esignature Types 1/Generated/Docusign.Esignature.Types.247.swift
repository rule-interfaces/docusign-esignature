import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientSignatureProviderOptions: Hashable, Sendable, JSON.Coded {
        @Named("cpfNumber")
        public var cpfNumber: String?
        @Named("cpfNumberMetadata")
        public var cpfNumberMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("oneTimePassword")
        public var oneTimePassword: String?
        @Named("oneTimePasswordMetadata")
        public var oneTimePasswordMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signerRole")
        public var signerRole: String?
        @Named("signerRoleMetadata")
        public var signerRoleMetadata: Docusign.Esignature.PropertyMetadata?
        public var sms: String?
        @Named("smsMetadata")
        public var smsMetadata: Docusign.Esignature.PropertyMetadata?

        public init(
            cpfNumber: String? = nil,
            cpfNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            oneTimePassword: String? = nil,
            oneTimePasswordMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signerRole: String? = nil,
            signerRoleMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            sms: String? = nil,
            smsMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.cpfNumber = cpfNumber
            self.cpfNumberMetadata = cpfNumberMetadata
            self.oneTimePassword = oneTimePassword
            self.oneTimePasswordMetadata = oneTimePasswordMetadata
            self.signerRole = signerRole
            self.signerRoleMetadata = signerRoleMetadata
            self.sms = sms
            self.smsMetadata = smsMetadata
        }
    }
}
