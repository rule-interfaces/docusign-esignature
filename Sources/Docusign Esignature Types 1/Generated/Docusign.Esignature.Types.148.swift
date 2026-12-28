import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeTransactionStatus: Hashable, Sendable, JSON.Coded {
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var status: String?
        @Named("transactionId")
        public var transactionId: String?

        public init(envelopeId: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, status: String? = nil, transactionId: String? = nil) {
            self.envelopeId = envelopeId
            self.errorDetails = errorDetails
            self.status = status
            self.transactionId = transactionId
        }
    }
}
