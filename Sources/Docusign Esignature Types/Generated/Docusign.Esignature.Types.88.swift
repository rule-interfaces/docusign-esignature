import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InlineTemplate: Hashable, Sendable, JSON.Coded {
        @Named("customFields")
        public var customFields: Docusign.Esignature.AccountCustomFields?
        public var documents: [Docusign.Esignature.Document]?
        public var envelope: Docusign.Esignature.Indirect<Docusign.Esignature.Envelope>?
        public var recipients: Docusign.Esignature.EnvelopeRecipients?
        public var sequence: String?

        public init(
            customFields: Docusign.Esignature.AccountCustomFields? = nil,
            documents: [Docusign.Esignature.Document]? = nil,
            envelope: Docusign.Esignature.Indirect<Docusign.Esignature.Envelope>? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            sequence: String? = nil
        ) {
            self.customFields = customFields
            self.documents = documents
            self.envelope = envelope
            self.recipients = recipients
            self.sequence = sequence
        }
    }
}
