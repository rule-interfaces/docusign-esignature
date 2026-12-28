import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceFolderContents: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        public var folder: Docusign.Esignature.Indirect<Docusign.Esignature.WorkspaceItem>?
        public var items: [Docusign.Esignature.WorkspaceItem]?
        @Named("parentFolders")
        public var parentFolders: [Docusign.Esignature.WorkspaceItem]?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?
        @Named("workspaceId")
        public var workspaceId: String?

        public init(
            endPosition: String? = nil,
            folder: Docusign.Esignature.Indirect<Docusign.Esignature.WorkspaceItem>? = nil,
            items: [Docusign.Esignature.WorkspaceItem]? = nil,
            parentFolders: [Docusign.Esignature.WorkspaceItem]? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil,
            workspaceId: String? = nil
        ) {
            self.endPosition = endPosition
            self.folder = folder
            self.items = items
            self.parentFolders = parentFolders
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
            self.workspaceId = workspaceId
        }
    }
}
