import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountIdentityInputOption: Hashable, Sendable, JSON.Coded {
        @Named("isRequired")
        public var isRequired: Bool?
        @Named("optionName")
        public var optionName: String?
        @Named("valueType")
        public var valueType: String?

        public init(isRequired: Bool? = nil, optionName: String? = nil, valueType: String? = nil) {
            self.isRequired = isRequired
            self.optionName = optionName
            self.valueType = valueType
        }
    }
}
