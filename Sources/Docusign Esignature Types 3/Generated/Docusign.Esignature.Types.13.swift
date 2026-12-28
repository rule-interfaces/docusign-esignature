public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateInformation: Hashable, Sendable, JSON.Coded {
        public var templates: [Docusign.Esignature.TemplateSummary]?

        public init(templates: [Docusign.Esignature.TemplateSummary]? = nil) {
            self.templates = templates
        }
    }
}
