import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopePublishTransaction: Hashable, Sendable, JSON.Coded {
        @Named("applyConnectSettings")
        public var applyConnectSettings: String?
        @Named("envelopeCount")
        public var envelopeCount: String?
        @Named("envelopeLevelErrorRollups")
        public var envelopeLevelErrorRollups: [Docusign.Esignature.EnvelopePublishTransactionErrorRollup]?
        @Named("envelopePublishTransactionId")
        public var envelopePublishTransactionId: String?
        @Named("errorCount")
        public var errorCount: String?
        @Named("fileLevelErrors")
        public var fileLevelErrors: [String]?
        @Named("noActionRequiredEnvelopeCount")
        public var noActionRequiredEnvelopeCount: String?
        @Named("processedEnvelopeCount")
        public var processedEnvelopeCount: String?
        @Named("processingStatus")
        public var processingStatus: String?
        @Named("resultsUri")
        public var resultsUri: String?
        @Named("submissionDate")
        public var submissionDate: String?
        @Named("submittedByUserInfo")
        public var submittedByUserInfo: Docusign.Esignature.UserInfo?
        @Named("submittedForPublishingEnvelopeCount")
        public var submittedForPublishingEnvelopeCount: String?

        public init(
            applyConnectSettings: String? = nil,
            envelopeCount: String? = nil,
            envelopeLevelErrorRollups: [Docusign.Esignature.EnvelopePublishTransactionErrorRollup]? = nil,
            envelopePublishTransactionId: String? = nil,
            errorCount: String? = nil,
            fileLevelErrors: [String]? = nil,
            noActionRequiredEnvelopeCount: String? = nil,
            processedEnvelopeCount: String? = nil,
            processingStatus: String? = nil,
            resultsUri: String? = nil,
            submissionDate: String? = nil,
            submittedByUserInfo: Docusign.Esignature.UserInfo? = nil,
            submittedForPublishingEnvelopeCount: String? = nil
        ) {
            self.applyConnectSettings = applyConnectSettings
            self.envelopeCount = envelopeCount
            self.envelopeLevelErrorRollups = envelopeLevelErrorRollups
            self.envelopePublishTransactionId = envelopePublishTransactionId
            self.errorCount = errorCount
            self.fileLevelErrors = fileLevelErrors
            self.noActionRequiredEnvelopeCount = noActionRequiredEnvelopeCount
            self.processedEnvelopeCount = processedEnvelopeCount
            self.processingStatus = processingStatus
            self.resultsUri = resultsUri
            self.submissionDate = submissionDate
            self.submittedByUserInfo = submittedByUserInfo
            self.submittedForPublishingEnvelopeCount = submittedForPublishingEnvelopeCount
        }
    }
}
