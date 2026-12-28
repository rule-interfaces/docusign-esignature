import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentHtmlDefinitionOriginal: Hashable, Sendable, JSON.Coded {
        @Named("documentId")
        public var documentId: String?
        @Named("documentIdGuid")
        public var documentIdGuid: String?
        @Named("htmlDefinition")
        public var htmlDefinition: Docusign.Esignature.DocumentHtmlDefinition?

        public init(documentId: String? = nil, documentIdGuid: String? = nil, htmlDefinition: Docusign.Esignature.DocumentHtmlDefinition? = nil) {
            self.documentId = documentId
            self.documentIdGuid = documentIdGuid
            self.htmlDefinition = htmlDefinition
        }
    }
}
