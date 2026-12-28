import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningGroup: Hashable, Sendable, JSON.Coded {
        public var created: String?
        @Named("createdBy")
        public var createdBy: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("groupEmail")
        public var groupEmail: String?
        @Named("groupName")
        public var groupName: String?
        @Named("groupType")
        public var groupType: String?
        public var modified: String?
        @Named("modifiedBy")
        public var modifiedBy: String?
        @Named("signingGroupId")
        public var signingGroupId: String?
        public var users: [Docusign.Esignature.SigningGroupUser]?

        public init(
            created: String? = nil,
            createdBy: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            groupEmail: String? = nil,
            groupName: String? = nil,
            groupType: String? = nil,
            modified: String? = nil,
            modifiedBy: String? = nil,
            signingGroupId: String? = nil,
            users: [Docusign.Esignature.SigningGroupUser]? = nil
        ) {
            self.created = created
            self.createdBy = createdBy
            self.errorDetails = errorDetails
            self.groupEmail = groupEmail
            self.groupName = groupName
            self.groupType = groupType
            self.modified = modified
            self.modifiedBy = modifiedBy
            self.signingGroupId = signingGroupId
            self.users = users
        }
    }
}
