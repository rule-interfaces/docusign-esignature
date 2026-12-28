import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeAuditEvent: Hashable, Sendable, JSON.Coded {
        @Named("eventFields")
        public var eventFields: [Docusign.Esignature.NameValue]?

        public init(eventFields: [Docusign.Esignature.NameValue]? = nil) {
            self.eventFields = eventFields
        }
    }
}
