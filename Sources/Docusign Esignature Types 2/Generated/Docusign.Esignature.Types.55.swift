import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryJournal: Hashable, Sendable, JSON.Coded {
        @Named("createdDate")
        public var createdDate: String?
        @Named("documentName")
        public var documentName: String?
        public var jurisdiction: Docusign.Esignature.Jurisdiction?
        @Named("notaryJournalId")
        public var notaryJournalId: String?
        @Named("notaryJournalMetaData")
        public var notaryJournalMetaData: Docusign.Esignature.NotaryJournalMetaData?
        @Named("signerName")
        public var signerName: String?

        public init(
            createdDate: String? = nil,
            documentName: String? = nil,
            jurisdiction: Docusign.Esignature.Jurisdiction? = nil,
            notaryJournalId: String? = nil,
            notaryJournalMetaData: Docusign.Esignature.NotaryJournalMetaData? = nil,
            signerName: String? = nil
        ) {
            self.createdDate = createdDate
            self.documentName = documentName
            self.jurisdiction = jurisdiction
            self.notaryJournalId = notaryJournalId
            self.notaryJournalMetaData = notaryJournalMetaData
            self.signerName = signerName
        }
    }
}
