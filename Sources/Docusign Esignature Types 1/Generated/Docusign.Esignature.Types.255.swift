import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEnvelope: Hashable, Sendable, JSON.Coded {
        @Named("bulkRecipientRow")
        public var bulkRecipientRow: String?
        @Named("bulkStatus")
        public var bulkStatus: String?
        public var email: String?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("envelopeUri")
        public var envelopeUri: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var name: String?
        @Named("submittedDateTime")
        public var submittedDateTime: String?
        @Named("transactionId")
        public var transactionId: String?

        public init(
            bulkRecipientRow: String? = nil,
            bulkStatus: String? = nil,
            email: String? = nil,
            envelopeId: String? = nil,
            envelopeUri: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            name: String? = nil,
            submittedDateTime: String? = nil,
            transactionId: String? = nil
        ) {
            self.bulkRecipientRow = bulkRecipientRow
            self.bulkStatus = bulkStatus
            self.email = email
            self.envelopeId = envelopeId
            self.envelopeUri = envelopeUri
            self.errorDetails = errorDetails
            self.name = name
            self.submittedDateTime = submittedDateTime
            self.transactionId = transactionId
        }
    }
}
