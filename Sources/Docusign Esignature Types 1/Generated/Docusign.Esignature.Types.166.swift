import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenFormField: Hashable, Sendable, JSON.Coded {
        @Named("connectedObjectDetails")
        public var connectedObjectDetails: Docusign.Esignature.ConnectedObjectDetails?
        @Named("defaultValue")
        public var defaultValue: String?
        public var description: String?
        public var filter: String?
        public var format: Docusign.Esignature.DocGenFormat?
        @Named("fullyQualifiedPath")
        public var fullyQualifiedPath: String?
        public var hidden: String?
        public var label: String?
        public var name: String?
        public var options: [Docusign.Esignature.DocGenFormFieldOption]?
        public var order: String?
        @Named("predefinedValidation")
        public var predefinedValidation: String?
        @Named("readOnly")
        public var readOnly: String?
        public var required: String?
        @Named("rowValues")
        public var rowValues: [Docusign.Esignature.DocGenFormFieldRowValue]?
        public var type: String?
        public var validation: Docusign.Esignature.DocGenFormFieldValidation?
        public var value: String?

        public init(
            connectedObjectDetails: Docusign.Esignature.ConnectedObjectDetails? = nil,
            defaultValue: String? = nil,
            description: String? = nil,
            filter: String? = nil,
            format: Docusign.Esignature.DocGenFormat? = nil,
            fullyQualifiedPath: String? = nil,
            hidden: String? = nil,
            label: String? = nil,
            name: String? = nil,
            options: [Docusign.Esignature.DocGenFormFieldOption]? = nil,
            order: String? = nil,
            predefinedValidation: String? = nil,
            readOnly: String? = nil,
            required: String? = nil,
            rowValues: [Docusign.Esignature.DocGenFormFieldRowValue]? = nil,
            type: String? = nil,
            validation: Docusign.Esignature.DocGenFormFieldValidation? = nil,
            value: String? = nil
        ) {
            self.connectedObjectDetails = connectedObjectDetails
            self.defaultValue = defaultValue
            self.description = description
            self.filter = filter
            self.format = format
            self.fullyQualifiedPath = fullyQualifiedPath
            self.hidden = hidden
            self.label = label
            self.name = name
            self.options = options
            self.order = order
            self.predefinedValidation = predefinedValidation
            self.readOnly = readOnly
            self.required = required
            self.rowValues = rowValues
            self.type = type
            self.validation = validation
            self.value = value
        }
    }
}
