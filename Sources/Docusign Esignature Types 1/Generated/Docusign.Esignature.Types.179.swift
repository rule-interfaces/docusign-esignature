import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerTemplate: Hashable, Sendable, JSON.Coded {
        public var sequence: String?
        @Named("templateId")
        public var templateId: String?

        public init(sequence: String? = nil, templateId: String? = nil) {
            self.sequence = sequence
            self.templateId = templateId
        }
    }
}
