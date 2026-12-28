import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientIdentityInputOption: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("phoneNumberList")
        public var phoneNumberList: [Docusign.Esignature.RecipientIdentityPhoneNumber]?
        @Named("stringValue")
        public var stringValue: String?
        @Named("valueType")
        public var valueType: String?

        public init(name: String? = nil, phoneNumberList: [Docusign.Esignature.RecipientIdentityPhoneNumber]? = nil, stringValue: String? = nil, valueType: String? = nil) {
            self.name = name
            self.phoneNumberList = phoneNumberList
            self.stringValue = stringValue
            self.valueType = valueType
        }
    }
}
