import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendingList: Hashable, Sendable, JSON.Coded {
        @Named("bulkCopies")
        public var bulkCopies: [Docusign.Esignature.BulkSendingCopy]?
        @Named("listId")
        public var listId: String?
        public var name: String?

        public init(bulkCopies: [Docusign.Esignature.BulkSendingCopy]? = nil, listId: String? = nil, name: String? = nil) {
            self.bulkCopies = bulkCopies
            self.listId = listId
            self.name = name
        }
    }
}
