import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerFormRecipient: Hashable, Sendable, JSON.Coded {
        @Named("accessCode")
        public var accessCode: String?
        @Named("accessCodeLocked")
        public var accessCodeLocked: String?
        @Named("accessCodeRequired")
        public var accessCodeRequired: String?
        public var email: String?
        @Named("emailLocked")
        public var emailLocked: String?
        @Named("idCheckConfigurationName")
        public var idCheckConfigurationName: String?
        @Named("idCheckRequired")
        public var idCheckRequired: String?
        public var name: String?
        @Named("recipientType")
        public var recipientType: String?
        @Named("roleName")
        public var roleName: String?
        @Named("routingOrder")
        public var routingOrder: String?
        @Named("templateRequiresIdLookup")
        public var templateRequiresIdLookup: String?
        @Named("userNameLocked")
        public var userNameLocked: String?

        public init(
            accessCode: String? = nil,
            accessCodeLocked: String? = nil,
            accessCodeRequired: String? = nil,
            email: String? = nil,
            emailLocked: String? = nil,
            idCheckConfigurationName: String? = nil,
            idCheckRequired: String? = nil,
            name: String? = nil,
            recipientType: String? = nil,
            roleName: String? = nil,
            routingOrder: String? = nil,
            templateRequiresIdLookup: String? = nil,
            userNameLocked: String? = nil
        ) {
            self.accessCode = accessCode
            self.accessCodeLocked = accessCodeLocked
            self.accessCodeRequired = accessCodeRequired
            self.email = email
            self.emailLocked = emailLocked
            self.idCheckConfigurationName = idCheckConfigurationName
            self.idCheckRequired = idCheckRequired
            self.name = name
            self.recipientType = recipientType
            self.roleName = roleName
            self.routingOrder = routingOrder
            self.templateRequiresIdLookup = templateRequiresIdLookup
            self.userNameLocked = userNameLocked
        }
    }
}
