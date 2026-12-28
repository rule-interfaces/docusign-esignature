import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateDocumentsResult: Hashable, Sendable, JSON.Coded {
        @Named("templateDocuments")
        public var templateDocuments: [Docusign.Esignature.EnvelopeDocument]?
        @Named("templateId")
        public var templateId: String?

        public init(templateDocuments: [Docusign.Esignature.EnvelopeDocument]? = nil, templateId: String? = nil) {
            self.templateDocuments = templateDocuments
            self.templateId = templateId
        }
    }
}
