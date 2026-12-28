import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerFormFormDataEnvelope: Hashable, Sendable, JSON.Coded {
        @Named("envelopeId")
        public var envelopeId: String?
        public var recipients: [Docusign.Esignature.PowerFormFormDataRecipient]?

        public init(envelopeId: String? = nil, recipients: [Docusign.Esignature.PowerFormFormDataRecipient]? = nil) {
            self.envelopeId = envelopeId
            self.recipients = recipients
        }
    }
}
