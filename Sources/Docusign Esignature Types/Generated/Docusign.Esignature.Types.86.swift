import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendingCopyRecipient: Hashable, Sendable, JSON.Coded {
        @Named("accessCode")
        public var accessCode: String?
        @Named("clientUserId")
        public var clientUserId: String?
        @Named("customFields")
        public var customFields: [String]?
        @Named("deliveryMethod")
        public var deliveryMethod: String?
        public var email: String?
        @Named("emailNotification")
        public var emailNotification: Docusign.Esignature.RecipientEmailNotification?
        @Named("embeddedRecipientStartURL")
        public var embeddedRecipientStartUrl: String?
        @Named("faxNumber")
        public var faxNumber: String?
        @Named("hostEmail")
        public var hostEmail: String?
        @Named("hostName")
        public var hostName: String?
        @Named("idCheckConfigurationName")
        public var idCheckConfigurationName: String?
        @Named("idCheckInformationInput")
        public var idCheckInformationInput: Docusign.Esignature.IdCheckInformationInput?
        @Named("identificationMethod")
        public var identificationMethod: String?
        @Named("identityVerification")
        public var identityVerification: Docusign.Esignature.RecipientIdentityVerification?
        public var name: String?
        public var note: String?
        @Named("phoneAuthentication")
        public var phoneAuthentication: Docusign.Esignature.RecipientPhoneAuthentication?
        @Named("recipientId")
        public var recipientId: String?
        @Named("recipientSignatureProviders")
        public var recipientSignatureProviders: [Docusign.Esignature.RecipientSignatureProvider]?
        @Named("roleName")
        public var roleName: String?
        @Named("signerName")
        public var signerName: String?
        @Named("signingGroupId")
        public var signingGroupId: String?
        @Named("smsAuthentication")
        public var smsAuthentication: Docusign.Esignature.RecipientSMSAuthentication?
        @Named("socialAuthentications")
        public var socialAuthentications: [Docusign.Esignature.SocialAuthentication]?
        public var tabs: [Docusign.Esignature.BulkSendingCopyTab]?

        @inline(never)
        public init(
            accessCode: String? = nil,
            clientUserId: String? = nil,
            customFields: [String]? = nil,
            deliveryMethod: String? = nil,
            email: String? = nil,
            emailNotification: Docusign.Esignature.RecipientEmailNotification? = nil,
            embeddedRecipientStartUrl: String? = nil,
            faxNumber: String? = nil,
            hostEmail: String? = nil,
            hostName: String? = nil,
            idCheckConfigurationName: String? = nil,
            idCheckInformationInput: Docusign.Esignature.IdCheckInformationInput? = nil,
            identificationMethod: String? = nil,
            identityVerification: Docusign.Esignature.RecipientIdentityVerification? = nil,
            name: String? = nil,
            note: String? = nil,
            phoneAuthentication: Docusign.Esignature.RecipientPhoneAuthentication? = nil,
            recipientId: String? = nil,
            recipientSignatureProviders: [Docusign.Esignature.RecipientSignatureProvider]? = nil,
            roleName: String? = nil,
            signerName: String? = nil,
            signingGroupId: String? = nil,
            smsAuthentication: Docusign.Esignature.RecipientSMSAuthentication? = nil,
            socialAuthentications: [Docusign.Esignature.SocialAuthentication]? = nil,
            tabs: [Docusign.Esignature.BulkSendingCopyTab]? = nil
        ) {
            self.accessCode = accessCode
            self.clientUserId = clientUserId
            self.customFields = customFields
            self.deliveryMethod = deliveryMethod
            self.email = email
            self.emailNotification = emailNotification
            self.embeddedRecipientStartUrl = embeddedRecipientStartUrl
            self.faxNumber = faxNumber
            self.hostEmail = hostEmail
            self.hostName = hostName
            self.idCheckConfigurationName = idCheckConfigurationName
            self.idCheckInformationInput = idCheckInformationInput
            self.identificationMethod = identificationMethod
            self.identityVerification = identityVerification
            self.name = name
            self.note = note
            self.phoneAuthentication = phoneAuthentication
            self.recipientId = recipientId
            self.recipientSignatureProviders = recipientSignatureProviders
            self.roleName = roleName
            self.signerName = signerName
            self.signingGroupId = signingGroupId
            self.smsAuthentication = smsAuthentication
            self.socialAuthentications = socialAuthentications
            self.tabs = tabs
        }
    }
}
