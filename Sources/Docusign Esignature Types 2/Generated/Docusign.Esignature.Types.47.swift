import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentFieldsInformation: Hashable, Sendable, JSON.Coded {
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?

        public init(documentFields: [Docusign.Esignature.NameValue]? = nil) {
            self.documentFields = documentFields
        }
    }
}
