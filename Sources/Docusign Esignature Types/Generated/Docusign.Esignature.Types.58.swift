import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderItemResponse: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        @Named("folderItems")
        public var folderItems: [Docusign.Esignature.FolderItem]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalRows")
        public var totalRows: String?

        public init(
            endPosition: String? = nil,
            folderItems: [Docusign.Esignature.FolderItem]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalRows: String? = nil
        ) {
            self.endPosition = endPosition
            self.folderItems = folderItems
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalRows = totalRows
        }
    }
}
