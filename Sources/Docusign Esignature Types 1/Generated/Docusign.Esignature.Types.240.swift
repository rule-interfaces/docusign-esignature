import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenFormFieldValidation: Hashable, Sendable, JSON.Coded {
        @Named("errorMessage")
        public var errorMessage: String?
        public var expression: String?

        public init(errorMessage: String? = nil, expression: String? = nil) {
            self.errorMessage = errorMessage
            self.expression = expression
        }
    }
}
