public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateAutoMatchList: Hashable, Sendable, JSON.Coded {
        public var templates: [Docusign.Esignature.TemplateAutoMatch]?

        public init(templates: [Docusign.Esignature.TemplateAutoMatch]? = nil) {
            self.templates = templates
        }
    }
}
