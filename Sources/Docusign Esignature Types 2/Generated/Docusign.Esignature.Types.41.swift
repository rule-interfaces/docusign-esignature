import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        @Named("accessType")
        public var accessType: String?
        @Named("dsGroupId")
        public var dsGroupId: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("groupId")
        public var groupId: String?
        @Named("groupName")
        public var groupName: String?
        @Named("groupType")
        public var groupType: String?
        @Named("isManagedByScim")
        public var isManagedByScim: Bool?
        @Named("lastModifiedOn")
        public var lastModifiedOn: String?
        @Named("permissionProfileId")
        public var permissionProfileId: String?
        @Named("userGroupType")
        public var userGroupType: String?
        public var users: [Docusign.Esignature.UserInfo]?
        @Named("usersCount")
        public var usersCount: String?

        public init(
            accessType: String? = nil,
            dsGroupId: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            groupId: String? = nil,
            groupName: String? = nil,
            groupType: String? = nil,
            isManagedByScim: Bool? = nil,
            lastModifiedOn: String? = nil,
            permissionProfileId: String? = nil,
            userGroupType: String? = nil,
            users: [Docusign.Esignature.UserInfo]? = nil,
            usersCount: String? = nil
        ) {
            self.accessType = accessType
            self.dsGroupId = dsGroupId
            self.errorDetails = errorDetails
            self.groupId = groupId
            self.groupName = groupName
            self.groupType = groupType
            self.isManagedByScim = isManagedByScim
            self.lastModifiedOn = lastModifiedOn
            self.permissionProfileId = permissionProfileId
            self.userGroupType = userGroupType
            self.users = users
            self.usersCount = usersCount
        }
    }
}
