import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormDataItem: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("listSelectedValue")
        public var listSelectedValue: String?
        public var name: String?
        @Named("numericalValue")
        public var numericalValue: String?
        @Named("originalNumericalValue")
        public var originalNumericalValue: String?
        @Named("originalValue")
        public var originalValue: String?
        public var value: String?

        public init(
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            listSelectedValue: String? = nil,
            name: String? = nil,
            numericalValue: String? = nil,
            originalNumericalValue: String? = nil,
            originalValue: String? = nil,
            value: String? = nil
        ) {
            self.errorDetails = errorDetails
            self.listSelectedValue = listSelectedValue
            self.name = name
            self.numericalValue = numericalValue
            self.originalNumericalValue = originalNumericalValue
            self.originalValue = originalValue
            self.value = value
        }
    }
}
