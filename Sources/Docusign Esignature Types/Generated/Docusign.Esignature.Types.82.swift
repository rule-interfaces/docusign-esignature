import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryJournalList: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        @Named("nextUri")
        public var nextUri: String?
        @Named("notaryJournals")
        public var notaryJournals: [Docusign.Esignature.NotaryJournal]?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            nextUri: String? = nil,
            notaryJournals: [Docusign.Esignature.NotaryJournal]? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.nextUri = nextUri
            self.notaryJournals = notaryJournals
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
