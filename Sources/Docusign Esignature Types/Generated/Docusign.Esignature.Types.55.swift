import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionProfile: Hashable, Sendable, JSON.Coded {
        @Named("modifiedByUsername")
        public var modifiedByUsername: String?
        @Named("modifiedDateTime")
        public var modifiedDateTime: String?
        @Named("permissionProfileId")
        public var permissionProfileId: String?
        @Named("permissionProfileName")
        public var permissionProfileName: String?
        public var settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>?
        @Named("userCount")
        public var userCount: String?
        public var users: [Docusign.Esignature.UserInformation]?

        public init(
            modifiedByUsername: String? = nil,
            modifiedDateTime: String? = nil,
            permissionProfileId: String? = nil,
            permissionProfileName: String? = nil,
            settings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountRoleSettings>? = nil,
            userCount: String? = nil,
            users: [Docusign.Esignature.UserInformation]? = nil
        ) {
            self.modifiedByUsername = modifiedByUsername
            self.modifiedDateTime = modifiedDateTime
            self.permissionProfileId = permissionProfileId
            self.permissionProfileName = permissionProfileName
            self.settings = settings
            self.userCount = userCount
            self.users = users
        }
    }
}
