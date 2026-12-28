import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateDocumentVisibilityList: Hashable, Sendable, JSON.Coded {
        @Named("documentVisibility")
        public var documentVisibility: [Docusign.Esignature.DocumentVisibility]?

        public init(documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil) {
            self.documentVisibility = documentVisibility
        }
    }
}
