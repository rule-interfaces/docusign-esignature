import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TemplateRole: Hashable, Sendable, JSON.Coded {
        @Named("accessCode")
        public var accessCode: String?
        @Named("additionalNotifications")
        public var additionalNotifications: [Docusign.Esignature.RecipientAdditionalNotification]?
        @Named("clientUserId")
        public var clientUserId: String?
        @Named("defaultRecipient")
        public var defaultRecipient: String?
        @Named("deliveryMethod")
        public var deliveryMethod: String?
        public var email: String?
        @Named("emailNotification")
        public var emailNotification: Docusign.Esignature.RecipientEmailNotification?
        @Named("embeddedRecipientStartURL")
        public var embeddedRecipientStartUrl: String?
        @Named("inPersonSignerName")
        public var inPersonSignerName: String?
        public var name: String?
        @Named("phoneNumber")
        public var phoneNumber: Docusign.Esignature.RecipientPhoneNumber?
        @Named("recipientSignatureProviders")
        public var recipientSignatureProviders: [Docusign.Esignature.RecipientSignatureProvider]?
        @Named("roleName")
        public var roleName: String?
        @Named("routingOrder")
        public var routingOrder: String?
        @Named("signingGroupId")
        public var signingGroupId: String?
        @Named("signingGroupName")
        public var signingGroupName: String?
        @Named("signingGroupType")
        public var signingGroupType: String?
        @Named("signingGroupUsers")
        public var signingGroupUsers: [Docusign.Esignature.UserInfo]?
        public var tabs: Docusign.Esignature.EnvelopeRecipientTabs?

        @inline(never)
        public init(
            accessCode: String? = nil,
            additionalNotifications: [Docusign.Esignature.RecipientAdditionalNotification]? = nil,
            clientUserId: String? = nil,
            defaultRecipient: String? = nil,
            deliveryMethod: String? = nil,
            email: String? = nil,
            emailNotification: Docusign.Esignature.RecipientEmailNotification? = nil,
            embeddedRecipientStartUrl: String? = nil,
            inPersonSignerName: String? = nil,
            name: String? = nil,
            phoneNumber: Docusign.Esignature.RecipientPhoneNumber? = nil,
            recipientSignatureProviders: [Docusign.Esignature.RecipientSignatureProvider]? = nil,
            roleName: String? = nil,
            routingOrder: String? = nil,
            signingGroupId: String? = nil,
            signingGroupName: String? = nil,
            signingGroupType: String? = nil,
            signingGroupUsers: [Docusign.Esignature.UserInfo]? = nil,
            tabs: Docusign.Esignature.EnvelopeRecipientTabs? = nil
        ) {
            self.accessCode = accessCode
            self.additionalNotifications = additionalNotifications
            self.clientUserId = clientUserId
            self.defaultRecipient = defaultRecipient
            self.deliveryMethod = deliveryMethod
            self.email = email
            self.emailNotification = emailNotification
            self.embeddedRecipientStartUrl = embeddedRecipientStartUrl
            self.inPersonSignerName = inPersonSignerName
            self.name = name
            self.phoneNumber = phoneNumber
            self.recipientSignatureProviders = recipientSignatureProviders
            self.roleName = roleName
            self.routingOrder = routingOrder
            self.signingGroupId = signingGroupId
            self.signingGroupName = signingGroupName
            self.signingGroupType = signingGroupType
            self.signingGroupUsers = signingGroupUsers
            self.tabs = tabs
        }
    }
}
