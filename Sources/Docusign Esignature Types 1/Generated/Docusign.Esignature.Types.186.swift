import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientPhoneNumber: Hashable, Sendable, JSON.Coded {
        @Named("countryCode")
        public var countryCode: String?
        @Named("countryCodeMetadata")
        public var countryCodeMetadata: Docusign.Esignature.PropertyMetadata?
        public var number: String?
        @Named("numberMetadata")
        public var numberMetadata: Docusign.Esignature.PropertyMetadata?

        public init(countryCode: String? = nil, countryCodeMetadata: Docusign.Esignature.PropertyMetadata? = nil, number: String? = nil, numberMetadata: Docusign.Esignature.PropertyMetadata? = nil) {
            self.countryCode = countryCode
            self.countryCodeMetadata = countryCodeMetadata
            self.number = number
            self.numberMetadata = numberMetadata
        }
    }
}
