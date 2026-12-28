import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeViewTemplateSettings: Hashable, Sendable, JSON.Coded {
        @Named("showMatchingTemplatesPrompt")
        public var showMatchingTemplatesPrompt: String?

        public init(showMatchingTemplatesPrompt: String? = nil) {
            self.showMatchingTemplatesPrompt = showMatchingTemplatesPrompt
        }
    }
}
