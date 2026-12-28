import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NameValue: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var name: String?
        @Named("originalValue")
        public var originalValue: String?
        public var value: String?

        public init(errorDetails: Docusign.Esignature.ErrorDetails? = nil, name: String? = nil, originalValue: String? = nil, value: String? = nil) {
            self.errorDetails = errorDetails
            self.name = name
            self.originalValue = originalValue
            self.value = value
        }
    }
}
