import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var filter: Docusign.Esignature.Filter?
        @Named("folderId")
        public var folderId: String?
        @Named("folderItems")
        public var folderItems: [Docusign.Esignature.FolderItem]?
        public var folders: [Docusign.Esignature.Folder]?
        @Named("hasAccess")
        public var hasAccess: String?
        @Named("hasSubFolders")
        public var hasSubFolders: String?
        @Named("itemCount")
        public var itemCount: String?
        public var name: String?
        public var owner: Docusign.Esignature.UserInfo?
        @Named("parentFolderId")
        public var parentFolderId: String?
        @Named("parentFolderUri")
        public var parentFolderUri: String?
        @Named("subFolderCount")
        public var subFolderCount: String?
        public var type: String?
        public var uri: String?

        @inline(never)
        public init(
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            filter: Docusign.Esignature.Filter? = nil,
            folderId: String? = nil,
            folderItems: [Docusign.Esignature.FolderItem]? = nil,
            folders: [Docusign.Esignature.Folder]? = nil,
            hasAccess: String? = nil,
            hasSubFolders: String? = nil,
            itemCount: String? = nil,
            name: String? = nil,
            owner: Docusign.Esignature.UserInfo? = nil,
            parentFolderId: String? = nil,
            parentFolderUri: String? = nil,
            subFolderCount: String? = nil,
            type: String? = nil,
            uri: String? = nil
        ) {
            self.errorDetails = errorDetails
            self.filter = filter
            self.folderId = folderId
            self.folderItems = folderItems
            self.folders = folders
            self.hasAccess = hasAccess
            self.hasSubFolders = hasSubFolders
            self.itemCount = itemCount
            self.name = name
            self.owner = owner
            self.parentFolderId = parentFolderId
            self.parentFolderUri = parentFolderUri
            self.subFolderCount = subFolderCount
            self.type = type
            self.uri = uri
        }
    }
}
