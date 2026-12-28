import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderSharedItem: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("folderId")
        public var folderId: String?
        public var name: String?
        public var owner: Docusign.Esignature.UserInfo?
        @Named("parentFolderId")
        public var parentFolderId: String?
        @Named("parentFolderUri")
        public var parentFolderUri: String?
        public var shared: String?
        @Named("sharedGroups")
        public var sharedGroups: [Docusign.Esignature.MemberGroupSharedItem]?
        @Named("sharedUsers")
        public var sharedUsers: [Docusign.Esignature.UserSharedItem]?
        public var uri: String?
        public var user: Docusign.Esignature.UserInfo?

        @inline(never)
        public init(
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            folderId: String? = nil,
            name: String? = nil,
            owner: Docusign.Esignature.UserInfo? = nil,
            parentFolderId: String? = nil,
            parentFolderUri: String? = nil,
            shared: String? = nil,
            sharedGroups: [Docusign.Esignature.MemberGroupSharedItem]? = nil,
            sharedUsers: [Docusign.Esignature.UserSharedItem]? = nil,
            uri: String? = nil,
            user: Docusign.Esignature.UserInfo? = nil
        ) {
            self.errorDetails = errorDetails
            self.folderId = folderId
            self.name = name
            self.owner = owner
            self.parentFolderId = parentFolderId
            self.parentFolderUri = parentFolderUri
            self.shared = shared
            self.sharedGroups = sharedGroups
            self.sharedUsers = sharedUsers
            self.uri = uri
            self.user = user
        }
    }
}
