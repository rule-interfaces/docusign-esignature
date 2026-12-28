import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendingListSummaries: Hashable, Sendable, JSON.Coded {
        @Named("bulkListSummaries")
        public var bulkListSummaries: [Docusign.Esignature.BulkSendingListSummary]?

        public init(bulkListSummaries: [Docusign.Esignature.BulkSendingListSummary]? = nil) {
            self.bulkListSummaries = bulkListSummaries
        }
    }
}
