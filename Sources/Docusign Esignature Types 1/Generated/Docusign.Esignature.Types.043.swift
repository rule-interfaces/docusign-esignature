import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCustomField: Hashable, Sendable, JSON.Coded {
        @Named("configurationType")
        public var configurationType: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("fieldId")
        public var fieldId: String?
        @Named("listItems")
        public var listItems: [String]?
        public var name: String?
        public var required: String?
        public var show: String?
        public var value: String?

        public init(
            configurationType: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            fieldId: String? = nil,
            listItems: [String]? = nil,
            name: String? = nil,
            required: String? = nil,
            show: String? = nil,
            value: String? = nil
        ) {
            self.configurationType = configurationType
            self.errorDetails = errorDetails
            self.fieldId = fieldId
            self.listItems = listItems
            self.name = name
            self.required = required
            self.show = show
            self.value = value
        }
    }
}
