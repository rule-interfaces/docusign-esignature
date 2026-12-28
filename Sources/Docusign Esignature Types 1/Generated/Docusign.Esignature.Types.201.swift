import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeViewEnvelopeCustomFieldSettings: Hashable, Sendable, JSON.Coded {
        @Named("showEnvelopeCustomFields")
        public var showEnvelopeCustomFields: String?

        public init(showEnvelopeCustomFields: String? = nil) {
            self.showEnvelopeCustomFields = showEnvelopeCustomFields
        }
    }
}
