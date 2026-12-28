import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkEnvelopeStatus: Hashable, Sendable, JSON.Coded {
        @Named("batchId")
        public var batchId: String?
        @Named("batchSize")
        public var batchSize: String?
        @Named("bulkEnvelopes")
        public var bulkEnvelopes: [Docusign.Esignature.BulkEnvelope]?
        @Named("bulkEnvelopesBatchUri")
        public var bulkEnvelopesBatchUri: String?
        @Named("endPosition")
        public var endPosition: String?
        public var failed: String?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        public var queued: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        public var sent: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("submittedDate")
        public var submittedDate: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            batchId: String? = nil,
            batchSize: String? = nil,
            bulkEnvelopes: [Docusign.Esignature.BulkEnvelope]? = nil,
            bulkEnvelopesBatchUri: String? = nil,
            endPosition: String? = nil,
            failed: String? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            queued: String? = nil,
            resultSetSize: String? = nil,
            sent: String? = nil,
            startPosition: String? = nil,
            submittedDate: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.batchId = batchId
            self.batchSize = batchSize
            self.bulkEnvelopes = bulkEnvelopes
            self.bulkEnvelopesBatchUri = bulkEnvelopesBatchUri
            self.endPosition = endPosition
            self.failed = failed
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.queued = queued
            self.resultSetSize = resultSetSize
            self.sent = sent
            self.startPosition = startPosition
            self.submittedDate = submittedDate
            self.totalSetSize = totalSetSize
        }
    }
}
