import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeAuditEventResponse: Hashable, Sendable, JSON.Coded {
        @Named("auditEvents")
        public var auditEvents: [Docusign.Esignature.EnvelopeAuditEvent]?

        public init(auditEvents: [Docusign.Esignature.EnvelopeAuditEvent]? = nil) {
            self.auditEvents = auditEvents
        }
    }
}
