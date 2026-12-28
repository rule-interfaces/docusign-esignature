import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendBatchSummary: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("actionStatus")
        public var actionStatus: String?
        @Named("batchId")
        public var batchId: String?
        @Named("batchName")
        public var batchName: String?
        @Named("batchSize")
        public var batchSize: String?
        @Named("batchUri")
        public var batchUri: String?
        public var failed: String?
        public var queued: String?
        public var sent: String?
        @Named("submittedDate")
        public var submittedDate: String?

        public init(
            action: String? = nil,
            actionStatus: String? = nil,
            batchId: String? = nil,
            batchName: String? = nil,
            batchSize: String? = nil,
            batchUri: String? = nil,
            failed: String? = nil,
            queued: String? = nil,
            sent: String? = nil,
            submittedDate: String? = nil
        ) {
            self.action = action
            self.actionStatus = actionStatus
            self.batchId = batchId
            self.batchName = batchName
            self.batchSize = batchSize
            self.batchUri = batchUri
            self.failed = failed
            self.queued = queued
            self.sent = sent
            self.submittedDate = submittedDate
        }
    }
}
