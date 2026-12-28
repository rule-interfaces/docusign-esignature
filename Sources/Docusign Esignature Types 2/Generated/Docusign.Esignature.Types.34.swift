import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentTemplateList: Hashable, Sendable, JSON.Coded {
        @Named("documentTemplates")
        public var documentTemplates: [Docusign.Esignature.DocumentTemplate]?

        public init(documentTemplates: [Docusign.Esignature.DocumentTemplate]? = nil) {
            self.documentTemplates = documentTemplates
        }
    }
}
