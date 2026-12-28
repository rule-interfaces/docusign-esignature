import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateMatch: Hashable, Sendable, JSON.Coded {
        @Named("documentEndPage")
        public var documentEndPage: String?
        @Named("documentStartPage")
        public var documentStartPage: String?
        @Named("matchPercentage")
        public var matchPercentage: String?

        public init(documentEndPage: String? = nil, documentStartPage: String? = nil, matchPercentage: String? = nil) {
            self.documentEndPage = documentEndPage
            self.documentStartPage = documentStartPage
            self.matchPercentage = matchPercentage
        }
    }
}
