import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendResponse: Hashable, Sendable, JSON.Coded {
        @Named("batchId")
        public var batchId: String?
        @Named("batchName")
        public var batchName: String?
        @Named("batchSize")
        public var batchSize: String?
        @Named("envelopeOrTemplateId")
        public var envelopeOrTemplateId: String?
        @Named("errorDetails")
        public var errorDetails: [String]?
        public var errors: [String]?
        @Named("queueLimit")
        public var queueLimit: String?
        @Named("totalQueued")
        public var totalQueued: String?

        public init(
            batchId: String? = nil,
            batchName: String? = nil,
            batchSize: String? = nil,
            envelopeOrTemplateId: String? = nil,
            errorDetails: [String]? = nil,
            errors: [String]? = nil,
            queueLimit: String? = nil,
            totalQueued: String? = nil
        ) {
            self.batchId = batchId
            self.batchName = batchName
            self.batchSize = batchSize
            self.envelopeOrTemplateId = envelopeOrTemplateId
            self.errorDetails = errorDetails
            self.errors = errors
            self.queueLimit = queueLimit
            self.totalQueued = totalQueued
        }
    }
}
