import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceItem: Hashable, Sendable, JSON.Coded {
        @Named("callerAuthorization")
        public var callerAuthorization: Docusign.Esignature.WorkspaceUserAuthorization?
        @Named("contentType")
        public var contentType: String?
        public var created: String?
        @Named("createdById")
        public var createdById: String?
        @Named("createdByInformation")
        public var createdByInformation: Docusign.Esignature.WorkspaceUser?
        public var `extension`: String?
        @Named("fileSize")
        public var fileSize: String?
        @Named("fileUri")
        public var fileUri: String?
        public var id: String?
        @Named("isPublic")
        public var isPublic: String?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedById")
        public var lastModifiedById: String?
        @Named("lastModifiedByInformation")
        public var lastModifiedByInformation: Docusign.Esignature.WorkspaceUser?
        public var name: String?
        @Named("pageCount")
        public var pageCount: String?
        @Named("parentFolderId")
        public var parentFolderId: String?
        @Named("parentFolderUri")
        public var parentFolderUri: String?
        public var sha256: String?
        @Named("thumbHeight")
        public var thumbHeight: String?
        public var thumbnail: Docusign.Esignature.Page?
        @Named("thumbWidth")
        public var thumbWidth: String?
        public var type: String?
        public var uri: String?
        @Named("userAuthorization")
        public var userAuthorization: Docusign.Esignature.WorkspaceUserAuthorization?

        @inline(never)
        public init(
            callerAuthorization: Docusign.Esignature.WorkspaceUserAuthorization? = nil,
            contentType: String? = nil,
            created: String? = nil,
            createdById: String? = nil,
            createdByInformation: Docusign.Esignature.WorkspaceUser? = nil,
            extension: String? = nil,
            fileSize: String? = nil,
            fileUri: String? = nil,
            id: String? = nil,
            isPublic: String? = nil,
            lastModified: String? = nil,
            lastModifiedById: String? = nil,
            lastModifiedByInformation: Docusign.Esignature.WorkspaceUser? = nil,
            name: String? = nil,
            pageCount: String? = nil,
            parentFolderId: String? = nil,
            parentFolderUri: String? = nil,
            sha256: String? = nil,
            thumbHeight: String? = nil,
            thumbnail: Docusign.Esignature.Page? = nil,
            thumbWidth: String? = nil,
            type: String? = nil,
            uri: String? = nil,
            userAuthorization: Docusign.Esignature.WorkspaceUserAuthorization? = nil
        ) {
            self.callerAuthorization = callerAuthorization
            self.contentType = contentType
            self.created = created
            self.createdById = createdById
            self.createdByInformation = createdByInformation
            self.`extension` = `extension`
            self.fileSize = fileSize
            self.fileUri = fileUri
            self.id = id
            self.isPublic = isPublic
            self.lastModified = lastModified
            self.lastModifiedById = lastModifiedById
            self.lastModifiedByInformation = lastModifiedByInformation
            self.name = name
            self.pageCount = pageCount
            self.parentFolderId = parentFolderId
            self.parentFolderUri = parentFolderUri
            self.sha256 = sha256
            self.thumbHeight = thumbHeight
            self.thumbnail = thumbnail
            self.thumbWidth = thumbWidth
            self.type = type
            self.uri = uri
            self.userAuthorization = userAuthorization
        }
    }
}
