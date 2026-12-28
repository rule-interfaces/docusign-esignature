import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenFormFieldResponse: Hashable, Sendable, JSON.Coded {
        @Named("docGenFormFields")
        public var docGenFormFields: [Docusign.Esignature.DocGenFormFields]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?

        public init(docGenFormFields: [Docusign.Esignature.DocGenFormFields]? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil) {
            self.docGenFormFields = docGenFormFields
            self.errorDetails = errorDetails
        }
    }
}
