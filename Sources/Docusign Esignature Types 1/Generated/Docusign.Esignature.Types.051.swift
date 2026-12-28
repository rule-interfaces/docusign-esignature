import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentTemplate: Hashable, Sendable, JSON.Coded {
        @Named("documentEndPage")
        public var documentEndPage: String?
        @Named("documentId")
        public var documentId: String?
        @Named("documentStartPage")
        public var documentStartPage: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("templateId")
        public var templateId: String?

        public init(documentEndPage: String? = nil, documentId: String? = nil, documentStartPage: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, templateId: String? = nil) {
            self.documentEndPage = documentEndPage
            self.documentId = documentId
            self.documentStartPage = documentStartPage
            self.errorDetails = errorDetails
            self.templateId = templateId
        }
    }
}
