import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentHtmlDefinitions: Hashable, Sendable, JSON.Coded {
        @Named("htmlDefinitions")
        public var htmlDefinitions: [String]?

        public init(htmlDefinitions: [String]? = nil) {
            self.htmlDefinitions = htmlDefinitions
        }
    }
}
