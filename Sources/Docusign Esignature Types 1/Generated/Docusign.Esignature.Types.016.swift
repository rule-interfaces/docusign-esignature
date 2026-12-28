import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandResources: Hashable, Sendable, JSON.Coded {
        @Named("createdByUserInfo")
        public var createdByUserInfo: Docusign.Esignature.UserInfo?
        @Named("createdDate")
        public var createdDate: String?
        @Named("dataNotSavedNotInMaster")
        public var dataNotSavedNotInMaster: [String]?
        @Named("modifiedByUserInfo")
        public var modifiedByUserInfo: Docusign.Esignature.UserInfo?
        @Named("modifiedDate")
        public var modifiedDate: String?
        @Named("modifiedTemplates")
        public var modifiedTemplates: [String]?
        @Named("resourcesContentType")
        public var resourcesContentType: String?
        @Named("resourcesContentUri")
        public var resourcesContentUri: String?

        @inline(never)
        public init(
            createdByUserInfo: Docusign.Esignature.UserInfo? = nil,
            createdDate: String? = nil,
            dataNotSavedNotInMaster: [String]? = nil,
            modifiedByUserInfo: Docusign.Esignature.UserInfo? = nil,
            modifiedDate: String? = nil,
            modifiedTemplates: [String]? = nil,
            resourcesContentType: String? = nil,
            resourcesContentUri: String? = nil
        ) {
            self.createdByUserInfo = createdByUserInfo
            self.createdDate = createdDate
            self.dataNotSavedNotInMaster = dataNotSavedNotInMaster
            self.modifiedByUserInfo = modifiedByUserInfo
            self.modifiedDate = modifiedDate
            self.modifiedTemplates = modifiedTemplates
            self.resourcesContentType = resourcesContentType
            self.resourcesContentUri = resourcesContentUri
        }
    }
}
