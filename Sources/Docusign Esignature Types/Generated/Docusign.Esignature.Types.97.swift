import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateSharedItem: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var owner: Docusign.Esignature.UserInfo?
        public var password: String?
        public var shared: String?
        @Named("sharedGroups")
        public var sharedGroups: [Docusign.Esignature.MemberGroupSharedItem]?
        @Named("sharedUsers")
        public var sharedUsers: [Docusign.Esignature.UserSharedItem]?
        @Named("templateId")
        public var templateId: String?
        @Named("templateName")
        public var templateName: String?

        public init(
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            owner: Docusign.Esignature.UserInfo? = nil,
            password: String? = nil,
            shared: String? = nil,
            sharedGroups: [Docusign.Esignature.MemberGroupSharedItem]? = nil,
            sharedUsers: [Docusign.Esignature.UserSharedItem]? = nil,
            templateId: String? = nil,
            templateName: String? = nil
        ) {
            self.errorDetails = errorDetails
            self.owner = owner
            self.password = password
            self.shared = shared
            self.sharedGroups = sharedGroups
            self.sharedUsers = sharedUsers
            self.templateId = templateId
            self.templateName = templateName
        }
    }
}
