import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateAutoMatch: Hashable, Sendable, JSON.Coded {
        @Named("autoMatch")
        public var autoMatch: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("templateId")
        public var templateId: String?

        public init(autoMatch: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, templateId: String? = nil) {
            self.autoMatch = autoMatch
            self.errorDetails = errorDetails
            self.templateId = templateId
        }
    }
}
