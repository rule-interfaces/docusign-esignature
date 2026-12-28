import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientIdentityPhoneNumber: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String?
        @Named("countryCodeLock")
        public var countryCodeLock: String?
        @Named("countryCodeMetadata")
        public var countryCodeMetadata: Docusign.Esignature.PropertyMetadata?
        public var `extension`: String?
        @Named("extensionMetadata")
        public var extensionMetadata: Docusign.Esignature.PropertyMetadata?
        public var number: String?
        @Named("numberMetadata")
        public var numberMetadata: Docusign.Esignature.PropertyMetadata?

        public init(
            countryCode: String? = nil,
            countryCodeLock: String? = nil,
            countryCodeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            extension: String? = nil,
            extensionMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            number: String? = nil,
            numberMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.countryCode = countryCode
            self.countryCodeLock = countryCodeLock
            self.countryCodeMetadata = countryCodeMetadata
            self.`extension` = `extension`
            self.extensionMetadata = extensionMetadata
            self.number = number
            self.numberMetadata = numberMetadata
        }
    }
}
