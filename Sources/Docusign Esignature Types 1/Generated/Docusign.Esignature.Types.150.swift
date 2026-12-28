import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendErrorStatus: Hashable, Sendable, JSON.Coded {
        public var created: String?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("errorMessage")
        public var errorMessage: String?
        @Named("recipientEmails")
        public var recipientEmails: [String]?

        public init(created: String? = nil, envelopeId: String? = nil, errorMessage: String? = nil, recipientEmails: [String]? = nil) {
            self.created = created
            self.envelopeId = envelopeId
            self.errorMessage = errorMessage
            self.recipientEmails = recipientEmails
        }
    }
}
