import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSummary: Hashable, Sendable, JSON.Coded {
        public var applied: String?
        @Named("documentId")
        public var documentId: String?
        @Named("documentName")
        public var documentName: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var name: String?
        @Named("templateId")
        public var templateId: String?
        @Named("templateMatch")
        public var templateMatch: Docusign.Esignature.TemplateMatch?
        public var uri: String?

        public init(
            applied: String? = nil,
            documentId: String? = nil,
            documentName: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            name: String? = nil,
            templateId: String? = nil,
            templateMatch: Docusign.Esignature.TemplateMatch? = nil,
            uri: String? = nil
        ) {
            self.applied = applied
            self.documentId = documentId
            self.documentName = documentName
            self.errorDetails = errorDetails
            self.name = name
            self.templateId = templateId
            self.templateMatch = templateMatch
            self.uri = uri
        }
    }
}
