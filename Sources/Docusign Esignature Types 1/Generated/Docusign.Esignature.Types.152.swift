import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendingListSummary: Hashable, Sendable, JSON.Coded {
        @Named("bulkSendListId")
        public var bulkSendListId: String?
        @Named("createdByUser")
        public var createdByUser: String?
        @Named("createdDate")
        public var createdDate: String?
        public var name: String?

        public init(bulkSendListId: String? = nil, createdByUser: String? = nil, createdDate: String? = nil, name: String? = nil) {
            self.bulkSendListId = bulkSendListId
            self.createdByUser = createdByUser
            self.createdDate = createdDate
            self.name = name
        }
    }
}
