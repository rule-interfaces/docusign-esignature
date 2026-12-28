public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SupportedLanguages: Hashable, Sendable, JSON.Coded {
        public var languages: [Docusign.Esignature.NameValue]?

        public init(languages: [Docusign.Esignature.NameValue]? = nil) {
            self.languages = languages
        }
    }
}
