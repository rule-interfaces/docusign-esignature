import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendBatchSummaries: Hashable, Sendable, JSON.Coded {
        @Named("batchSizeLimit")
        public var batchSizeLimit: String?
        @Named("bulkBatchSummaries")
        public var bulkBatchSummaries: [Docusign.Esignature.BulkSendBatchSummary]?
        @Named("bulkProcessQueueLimit")
        public var bulkProcessQueueLimit: String?
        @Named("bulkProcessTotalQueued")
        public var bulkProcessTotalQueued: String?
        @Named("endPosition")
        public var endPosition: String?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("queueLimit")
        public var queueLimit: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalQueued")
        public var totalQueued: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            batchSizeLimit: String? = nil,
            bulkBatchSummaries: [Docusign.Esignature.BulkSendBatchSummary]? = nil,
            bulkProcessQueueLimit: String? = nil,
            bulkProcessTotalQueued: String? = nil,
            endPosition: String? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            queueLimit: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalQueued: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.batchSizeLimit = batchSizeLimit
            self.bulkBatchSummaries = bulkBatchSummaries
            self.bulkProcessQueueLimit = bulkProcessQueueLimit
            self.bulkProcessTotalQueued = bulkProcessTotalQueued
            self.endPosition = endPosition
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.queueLimit = queueLimit
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalQueued = totalQueued
            self.totalSetSize = totalSetSize
        }
    }
}
