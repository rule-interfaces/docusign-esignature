import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeSummary: Hashable, Sendable, JSON.Coded {
        @Named("bulkEnvelopeStatus")
        public var bulkEnvelopeStatus: Docusign.Esignature.BulkEnvelopeStatus?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("recipientSigningUri")
        public var recipientSigningUri: String?
        @Named("recipientSigningUriError")
        public var recipientSigningUriError: String?
        public var status: String?
        @Named("statusDateTime")
        public var statusDateTime: String?
        public var uri: String?

        public init(
            bulkEnvelopeStatus: Docusign.Esignature.BulkEnvelopeStatus? = nil,
            envelopeId: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            recipientSigningUri: String? = nil,
            recipientSigningUriError: String? = nil,
            status: String? = nil,
            statusDateTime: String? = nil,
            uri: String? = nil
        ) {
            self.bulkEnvelopeStatus = bulkEnvelopeStatus
            self.envelopeId = envelopeId
            self.errorDetails = errorDetails
            self.recipientSigningUri = recipientSigningUri
            self.recipientSigningUriError = recipientSigningUriError
            self.status = status
            self.statusDateTime = statusDateTime
            self.uri = uri
        }
    }
}
