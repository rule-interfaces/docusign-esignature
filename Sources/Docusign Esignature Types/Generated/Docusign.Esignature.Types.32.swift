import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InPersonSigner: Hashable, Sendable, JSON.Coded {
        @Named("accessCode")
        public var accessCode: String?
        @Named("accessCodeMetadata")
        public var accessCodeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("addAccessCodeToEmail")
        public var addAccessCodeToEmail: String?
        @Named("allowSystemOverrideForLockedRecipient")
        public var allowSystemOverrideForLockedRecipient: String?
        @Named("autoNavigation")
        public var autoNavigation: String?
        @Named("autoRespondedReason")
        public var autoRespondedReason: String?
        @Named("bulkSendV2Recipient")
        public var bulkSendV2Recipient: String?
        @Named("canSignOffline")
        public var canSignOffline: String?
        @Named("clientUserId")
        public var clientUserId: String?
        @Named("completedCount")
        public var completedCount: String?
        @Named("creationReason")
        public var creationReason: String?
        @Named("customFields")
        public var customFields: [String]?
        @Named("declinedDateTime")
        public var declinedDateTime: String?
        @Named("declinedReason")
        public var declinedReason: String?
        @Named("defaultRecipient")
        public var defaultRecipient: String?
        @Named("deliveredDateTime")
        public var deliveredDateTime: String?
        @Named("deliveryMethod")
        public var deliveryMethod: String?
        @Named("deliveryMethodMetadata")
        public var deliveryMethodMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("designatorId")
        public var designatorId: String?
        @Named("designatorIdGuid")
        public var designatorIdGuid: String?
        @Named("documentTemplateId")
        public var documentTemplateId: String?
        @Named("documentVisibility")
        public var documentVisibility: [Docusign.Esignature.DocumentVisibility]?
        public var email: String?
        @Named("emailMetadata")
        public var emailMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("emailNotification")
        public var emailNotification: Docusign.Esignature.RecipientEmailNotification?
        @Named("embeddedRecipientStartURL")
        public var embeddedRecipientStartUrl: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("excludedDocuments")
        public var excludedDocuments: [String]?
        @Named("faxNumber")
        public var faxNumber: String?
        @Named("faxNumberMetadata")
        public var faxNumberMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("hostEmail")
        public var hostEmail: String?
        @Named("hostEmailMetadata")
        public var hostEmailMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("hostName")
        public var hostName: String?
        @Named("hostNameMetadata")
        public var hostNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("idCheckConfigurationName")
        public var idCheckConfigurationName: String?
        @Named("idCheckConfigurationNameMetadata")
        public var idCheckConfigurationNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("idCheckInformationInput")
        public var idCheckInformationInput: Docusign.Esignature.IdCheckInformationInput?
        @Named("identityVerification")
        public var identityVerification: Docusign.Esignature.RecipientIdentityVerification?
        @Named("inheritEmailNotificationConfiguration")
        public var inheritEmailNotificationConfiguration: String?
        @Named("inPersonSigningType")
        public var inPersonSigningType: String?
        @Named("inPersonSigningTypeMetadata")
        public var inPersonSigningTypeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("lockedRecipientPhoneAuthEditable")
        public var lockedRecipientPhoneAuthEditable: String?
        @Named("lockedRecipientSmsEditable")
        public var lockedRecipientSmsEditable: String?
        public var name: String?
        @Named("nameMetadata")
        public var nameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("notaryHost")
        public var notaryHost: Docusign.Esignature.Indirect<Docusign.Esignature.NotaryHost>?
        @Named("notaryId")
        public var notaryId: String?
        public var note: String?
        @Named("noteMetadata")
        public var noteMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("offlineAttributes")
        public var offlineAttributes: Docusign.Esignature.OfflineAttributes?
        @Named("phoneAuthentication")
        public var phoneAuthentication: Docusign.Esignature.RecipientPhoneAuthentication?
        @Named("proofFile")
        public var proofFile: Docusign.Esignature.RecipientProofFile?
        @Named("recipientAttachments")
        public var recipientAttachments: [Docusign.Esignature.RecipientAttachment]?
        @Named("recipientAuthenticationStatus")
        public var recipientAuthenticationStatus: Docusign.Esignature.AuthenticationStatus?
        @Named("recipientFeatureMetadata")
        public var recipientFeatureMetadata: [Docusign.Esignature.FeatureAvailableMetadata]?
        @Named("recipientId")
        public var recipientId: String?
        @Named("recipientIdGuid")
        public var recipientIdGuid: String?
        @Named("recipientSignatureProviders")
        public var recipientSignatureProviders: [Docusign.Esignature.RecipientSignatureProvider]?
        @Named("recipientSuppliesTabs")
        public var recipientSuppliesTabs: String?
        @Named("recipientType")
        public var recipientType: String?
        @Named("recipientTypeMetadata")
        public var recipientTypeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("requireIdLookup")
        public var requireIdLookup: String?
        @Named("requireIdLookupMetadata")
        public var requireIdLookupMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("requireSignerCertificate")
        public var requireSignerCertificate: String?
        @Named("requireSignOnPaper")
        public var requireSignOnPaper: String?
        @Named("requireUploadSignature")
        public var requireUploadSignature: String?
        @Named("roleName")
        public var roleName: String?
        @Named("routingOrder")
        public var routingOrder: String?
        @Named("routingOrderMetadata")
        public var routingOrderMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("sentDateTime")
        public var sentDateTime: String?
        @Named("signatureInfo")
        public var signatureInfo: Docusign.Esignature.RecipientSignatureInformation?
        @Named("signedDateTime")
        public var signedDateTime: String?
        @Named("signerEmail")
        public var signerEmail: String?
        @Named("signerEmailMetadata")
        public var signerEmailMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signerFirstName")
        public var signerFirstName: String?
        @Named("signerFirstNameMetadata")
        public var signerFirstNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signerLastName")
        public var signerLastName: String?
        @Named("signerLastNameMetadata")
        public var signerLastNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signerName")
        public var signerName: String?
        @Named("signerNameMetadata")
        public var signerNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signInEachLocation")
        public var signInEachLocation: String?
        @Named("signInEachLocationMetadata")
        public var signInEachLocationMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signingGroupId")
        public var signingGroupId: String?
        @Named("signingGroupIdMetadata")
        public var signingGroupIdMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("signingGroupName")
        public var signingGroupName: String?
        @Named("signingGroupType")
        public var signingGroupType: String?
        @Named("signingGroupUsers")
        public var signingGroupUsers: [Docusign.Esignature.UserInfo]?
        @Named("smsAuthentication")
        public var smsAuthentication: Docusign.Esignature.RecipientSMSAuthentication?
        @Named("socialAuthentications")
        public var socialAuthentications: [Docusign.Esignature.SocialAuthentication]?
        public var status: String?
        @Named("statusCode")
        public var statusCode: String?
        @Named("suppressEmails")
        public var suppressEmails: String?
        public var tabs: Docusign.Esignature.EnvelopeRecipientTabs?
        @Named("templateLocked")
        public var templateLocked: String?
        @Named("templateRequired")
        public var templateRequired: String?
        @Named("totalTabCount")
        public var totalTabCount: String?
        @Named("userId")
        public var userId: String?
        @Named("webFormRecipientViewId")
        public var webFormRecipientViewId: String?

        @inline(never)
        public init(
            accessCode: String? = nil,
            accessCodeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            addAccessCodeToEmail: String? = nil,
            allowSystemOverrideForLockedRecipient: String? = nil,
            autoNavigation: String? = nil,
            autoRespondedReason: String? = nil,
            bulkSendV2Recipient: String? = nil,
            canSignOffline: String? = nil,
            clientUserId: String? = nil,
            completedCount: String? = nil,
            creationReason: String? = nil,
            customFields: [String]? = nil,
            declinedDateTime: String? = nil,
            declinedReason: String? = nil,
            defaultRecipient: String? = nil,
            deliveredDateTime: String? = nil,
            deliveryMethod: String? = nil,
            deliveryMethodMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            designatorId: String? = nil,
            designatorIdGuid: String? = nil,
            documentTemplateId: String? = nil,
            documentVisibility: [Docusign.Esignature.DocumentVisibility]? = nil,
            email: String? = nil,
            emailMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            emailNotification: Docusign.Esignature.RecipientEmailNotification? = nil,
            embeddedRecipientStartUrl: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            excludedDocuments: [String]? = nil,
            faxNumber: String? = nil,
            faxNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            hostEmail: String? = nil,
            hostEmailMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            hostName: String? = nil,
            hostNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            idCheckConfigurationName: String? = nil,
            idCheckConfigurationNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            idCheckInformationInput: Docusign.Esignature.IdCheckInformationInput? = nil,
            identityVerification: Docusign.Esignature.RecipientIdentityVerification? = nil,
            inheritEmailNotificationConfiguration: String? = nil,
            inPersonSigningType: String? = nil,
            inPersonSigningTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            lockedRecipientPhoneAuthEditable: String? = nil,
            lockedRecipientSmsEditable: String? = nil,
            name: String? = nil,
            nameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            notaryHost: Docusign.Esignature.Indirect<Docusign.Esignature.NotaryHost>? = nil,
            notaryId: String? = nil,
            note: String? = nil,
            noteMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            offlineAttributes: Docusign.Esignature.OfflineAttributes? = nil,
            phoneAuthentication: Docusign.Esignature.RecipientPhoneAuthentication? = nil,
            proofFile: Docusign.Esignature.RecipientProofFile? = nil,
            recipientAttachments: [Docusign.Esignature.RecipientAttachment]? = nil,
            recipientAuthenticationStatus: Docusign.Esignature.AuthenticationStatus? = nil,
            recipientFeatureMetadata: [Docusign.Esignature.FeatureAvailableMetadata]? = nil,
            recipientId: String? = nil,
            recipientIdGuid: String? = nil,
            recipientSignatureProviders: [Docusign.Esignature.RecipientSignatureProvider]? = nil,
            recipientSuppliesTabs: String? = nil,
            recipientType: String? = nil,
            recipientTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            requireIdLookup: String? = nil,
            requireIdLookupMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            requireSignerCertificate: String? = nil,
            requireSignOnPaper: String? = nil,
            requireUploadSignature: String? = nil,
            roleName: String? = nil,
            routingOrder: String? = nil,
            routingOrderMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            sentDateTime: String? = nil,
            signatureInfo: Docusign.Esignature.RecipientSignatureInformation? = nil,
            signedDateTime: String? = nil,
            signerEmail: String? = nil,
            signerEmailMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signerFirstName: String? = nil,
            signerFirstNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signerLastName: String? = nil,
            signerLastNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signerName: String? = nil,
            signerNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signInEachLocation: String? = nil,
            signInEachLocationMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signingGroupId: String? = nil,
            signingGroupIdMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            signingGroupName: String? = nil,
            signingGroupType: String? = nil,
            signingGroupUsers: [Docusign.Esignature.UserInfo]? = nil,
            smsAuthentication: Docusign.Esignature.RecipientSMSAuthentication? = nil,
            socialAuthentications: [Docusign.Esignature.SocialAuthentication]? = nil,
            status: String? = nil,
            statusCode: String? = nil,
            suppressEmails: String? = nil,
            tabs: Docusign.Esignature.EnvelopeRecipientTabs? = nil,
            templateLocked: String? = nil,
            templateRequired: String? = nil,
            totalTabCount: String? = nil,
            userId: String? = nil,
            webFormRecipientViewId: String? = nil
        ) {
            self.accessCode = accessCode
            self.accessCodeMetadata = accessCodeMetadata
            self.addAccessCodeToEmail = addAccessCodeToEmail
            self.allowSystemOverrideForLockedRecipient = allowSystemOverrideForLockedRecipient
            self.autoNavigation = autoNavigation
            self.autoRespondedReason = autoRespondedReason
            self.bulkSendV2Recipient = bulkSendV2Recipient
            self.canSignOffline = canSignOffline
            self.clientUserId = clientUserId
            self.completedCount = completedCount
            self.creationReason = creationReason
            self.customFields = customFields
            self.declinedDateTime = declinedDateTime
            self.declinedReason = declinedReason
            self.defaultRecipient = defaultRecipient
            self.deliveredDateTime = deliveredDateTime
            self.deliveryMethod = deliveryMethod
            self.deliveryMethodMetadata = deliveryMethodMetadata
            self.designatorId = designatorId
            self.designatorIdGuid = designatorIdGuid
            self.documentTemplateId = documentTemplateId
            self.documentVisibility = documentVisibility
            self.email = email
            self.emailMetadata = emailMetadata
            self.emailNotification = emailNotification
            self.embeddedRecipientStartUrl = embeddedRecipientStartUrl
            self.errorDetails = errorDetails
            self.excludedDocuments = excludedDocuments
            self.faxNumber = faxNumber
            self.faxNumberMetadata = faxNumberMetadata
            self.hostEmail = hostEmail
            self.hostEmailMetadata = hostEmailMetadata
            self.hostName = hostName
            self.hostNameMetadata = hostNameMetadata
            self.idCheckConfigurationName = idCheckConfigurationName
            self.idCheckConfigurationNameMetadata = idCheckConfigurationNameMetadata
            self.idCheckInformationInput = idCheckInformationInput
            self.identityVerification = identityVerification
            self.inheritEmailNotificationConfiguration = inheritEmailNotificationConfiguration
            self.inPersonSigningType = inPersonSigningType
            self.inPersonSigningTypeMetadata = inPersonSigningTypeMetadata
            self.lockedRecipientPhoneAuthEditable = lockedRecipientPhoneAuthEditable
            self.lockedRecipientSmsEditable = lockedRecipientSmsEditable
            self.name = name
            self.nameMetadata = nameMetadata
            self.notaryHost = notaryHost
            self.notaryId = notaryId
            self.note = note
            self.noteMetadata = noteMetadata
            self.offlineAttributes = offlineAttributes
            self.phoneAuthentication = phoneAuthentication
            self.proofFile = proofFile
            self.recipientAttachments = recipientAttachments
            self.recipientAuthenticationStatus = recipientAuthenticationStatus
            self.recipientFeatureMetadata = recipientFeatureMetadata
            self.recipientId = recipientId
            self.recipientIdGuid = recipientIdGuid
            self.recipientSignatureProviders = recipientSignatureProviders
            self.recipientSuppliesTabs = recipientSuppliesTabs
            self.recipientType = recipientType
            self.recipientTypeMetadata = recipientTypeMetadata
            self.requireIdLookup = requireIdLookup
            self.requireIdLookupMetadata = requireIdLookupMetadata
            self.requireSignerCertificate = requireSignerCertificate
            self.requireSignOnPaper = requireSignOnPaper
            self.requireUploadSignature = requireUploadSignature
            self.roleName = roleName
            self.routingOrder = routingOrder
            self.routingOrderMetadata = routingOrderMetadata
            self.sentDateTime = sentDateTime
            self.signatureInfo = signatureInfo
            self.signedDateTime = signedDateTime
            self.signerEmail = signerEmail
            self.signerEmailMetadata = signerEmailMetadata
            self.signerFirstName = signerFirstName
            self.signerFirstNameMetadata = signerFirstNameMetadata
            self.signerLastName = signerLastName
            self.signerLastNameMetadata = signerLastNameMetadata
            self.signerName = signerName
            self.signerNameMetadata = signerNameMetadata
            self.signInEachLocation = signInEachLocation
            self.signInEachLocationMetadata = signInEachLocationMetadata
            self.signingGroupId = signingGroupId
            self.signingGroupIdMetadata = signingGroupIdMetadata
            self.signingGroupName = signingGroupName
            self.signingGroupType = signingGroupType
            self.signingGroupUsers = signingGroupUsers
            self.smsAuthentication = smsAuthentication
            self.socialAuthentications = socialAuthentications
            self.status = status
            self.statusCode = statusCode
            self.suppressEmails = suppressEmails
            self.tabs = tabs
            self.templateLocked = templateLocked
            self.templateRequired = templateRequired
            self.totalTabCount = totalTabCount
            self.userId = userId
            self.webFormRecipientViewId = webFormRecipientViewId
        }
    }
}
