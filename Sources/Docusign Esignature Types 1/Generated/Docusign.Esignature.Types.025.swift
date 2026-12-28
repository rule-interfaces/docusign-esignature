import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendBatchStatus: Hashable, Sendable, JSON.Coded {
        public var action: String?
        @Named("actionStatus")
        public var actionStatus: String?
        @Named("batchId")
        public var batchId: String?
        @Named("batchName")
        public var batchName: String?
        @Named("batchSize")
        public var batchSize: String?
        @Named("bulkErrors")
        public var bulkErrors: [Docusign.Esignature.BulkSendErrorStatus]?
        @Named("envelopeIdOrTemplateId")
        public var envelopeIdOrTemplateId: String?
        @Named("envelopesInfo")
        public var envelopesInfo: Docusign.Esignature.BulkSendEnvelopesInfo?
        @Named("envelopesUri")
        public var envelopesUri: String?
        public var failed: String?
        @Named("mailingListId")
        public var mailingListId: String?
        @Named("mailingListName")
        public var mailingListName: String?
        @Named("ownerUserId")
        public var ownerUserId: String?
        public var queued: String?
        @Named("resendsRemaining")
        public var resendsRemaining: String?
        @Named("senderUserId")
        public var senderUserId: String?
        public var sent: String?
        @Named("submittedDate")
        public var submittedDate: String?

        public init(
            action: String? = nil,
            actionStatus: String? = nil,
            batchId: String? = nil,
            batchName: String? = nil,
            batchSize: String? = nil,
            bulkErrors: [Docusign.Esignature.BulkSendErrorStatus]? = nil,
            envelopeIdOrTemplateId: String? = nil,
            envelopesInfo: Docusign.Esignature.BulkSendEnvelopesInfo? = nil,
            envelopesUri: String? = nil,
            failed: String? = nil,
            mailingListId: String? = nil,
            mailingListName: String? = nil,
            ownerUserId: String? = nil,
            queued: String? = nil,
            resendsRemaining: String? = nil,
            senderUserId: String? = nil,
            sent: String? = nil,
            submittedDate: String? = nil
        ) {
            self.action = action
            self.actionStatus = actionStatus
            self.batchId = batchId
            self.batchName = batchName
            self.batchSize = batchSize
            self.bulkErrors = bulkErrors
            self.envelopeIdOrTemplateId = envelopeIdOrTemplateId
            self.envelopesInfo = envelopesInfo
            self.envelopesUri = envelopesUri
            self.failed = failed
            self.mailingListId = mailingListId
            self.mailingListName = mailingListName
            self.ownerUserId = ownerUserId
            self.queued = queued
            self.resendsRemaining = resendsRemaining
            self.senderUserId = senderUserId
            self.sent = sent
            self.submittedDate = submittedDate
        }
    }
}
