import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopesInformation: Hashable, Sendable, JSON.Coded {
        @Named("continuationToken")
        public var continuationToken: String?
        @Named("endPosition")
        public var endPosition: String?
        public var envelopes: [Docusign.Esignature.Envelope]?
        @Named("envelopeSearchSource")
        public var envelopeSearchSource: String?
        @Named("envelopeTransactionStatuses")
        public var envelopeTransactionStatuses: [Docusign.Esignature.EnvelopeTransactionStatus]?
        public var folders: [Docusign.Esignature.Folder]?
        @Named("lastQueriedDateTime")
        public var lastQueriedDateTime: String?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            continuationToken: String? = nil,
            endPosition: String? = nil,
            envelopes: [Docusign.Esignature.Envelope]? = nil,
            envelopeSearchSource: String? = nil,
            envelopeTransactionStatuses: [Docusign.Esignature.EnvelopeTransactionStatus]? = nil,
            folders: [Docusign.Esignature.Folder]? = nil,
            lastQueriedDateTime: String? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.continuationToken = continuationToken
            self.endPosition = endPosition
            self.envelopes = envelopes
            self.envelopeSearchSource = envelopeSearchSource
            self.envelopeTransactionStatuses = envelopeTransactionStatuses
            self.folders = folders
            self.lastQueriedDateTime = lastQueriedDateTime
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
