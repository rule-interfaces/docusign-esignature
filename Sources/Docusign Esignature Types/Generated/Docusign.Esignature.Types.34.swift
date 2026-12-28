import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryRecipient: Hashable, Sendable, JSON.Coded {
        @Named("accessCode")
        public var accessCode: String?
        @Named("accessCodeMetadata")
        public var accessCodeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("addAccessCodeToEmail")
        public var addAccessCodeToEmail: String?
        @Named("additionalNotifications")
        public var additionalNotifications: [Docusign.Esignature.RecipientAdditionalNotification]?
        @Named("agentCanEditEmail")
        public var agentCanEditEmail: String?
        @Named("agentCanEditName")
        public var agentCanEditName: String?
        @Named("allowSystemOverrideForLockedRecipient")
        public var allowSystemOverrideForLockedRecipient: String?
        @Named("autoNavigation")
        public var autoNavigation: String?
        @Named("autoRespondedReason")
        public var autoRespondedReason: String?
        @Named("bulkRecipientsUri")
        public var bulkRecipientsUri: String?
        @Named("bulkSendV2Recipient")
        public var bulkSendV2Recipient: String?
        @Named("canNotaryCorrectEnvelope")
        public var canNotaryCorrectEnvelope: String?
        @Named("canSignOffline")
        public var canSignOffline: String?
        @Named("clientUserId")
        public var clientUserId: String?
        @Named("completedCount")
        public var completedCount: String?
        @Named("consentDetailsList")
        public var consentDetailsList: [Docusign.Esignature.ConsentDetails]?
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
        @Named("delegatedBy")
        public var delegatedBy: Docusign.Esignature.DelegationInfo?
        @Named("delegatedTo")
        public var delegatedTo: [Docusign.Esignature.DelegationInfo]?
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
        @Named("emailRecipientPostSigningURL")
        public var emailRecipientPostSigningUrl: String?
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
        @Named("firstName")
        public var firstName: String?
        @Named("firstNameMetadata")
        public var firstNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("fullName")
        public var fullName: String?
        @Named("fullNameMetadata")
        public var fullNameMetadata: Docusign.Esignature.PropertyMetadata?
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
        @Named("isBulkRecipient")
        public var isBulkRecipient: String?
        @Named("isBulkRecipientMetadata")
        public var isBulkRecipientMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("lastName")
        public var lastName: String?
        @Named("lastNameMetadata")
        public var lastNameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("liveOakStartURL")
        public var liveOakStartUrl: String?
        @Named("lockedRecipientPhoneAuthEditable")
        public var lockedRecipientPhoneAuthEditable: String?
        @Named("lockedRecipientSmsEditable")
        public var lockedRecipientSmsEditable: String?
        public var name: String?
        @Named("nameMetadata")
        public var nameMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("notaryId")
        public var notaryId: String?
        @Named("notarySignerEmailSent")
        public var notarySignerEmailSent: String?
        @Named("notarySigners")
        public var notarySigners: [String]?
        @Named("notarySourceType")
        public var notarySourceType: String?
        @Named("notaryThirdPartyPartner")
        public var notaryThirdPartyPartner: String?
        @Named("notaryType")
        public var notaryType: String?
        public var note: String?
        @Named("noteMetadata")
        public var noteMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("offlineAttributes")
        public var offlineAttributes: Docusign.Esignature.OfflineAttributes?
        @Named("phoneAuthentication")
        public var phoneAuthentication: Docusign.Esignature.RecipientPhoneAuthentication?
        @Named("phoneNumber")
        public var phoneNumber: Docusign.Esignature.RecipientPhoneNumber?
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
            additionalNotifications: [Docusign.Esignature.RecipientAdditionalNotification]? = nil,
            agentCanEditEmail: String? = nil,
            agentCanEditName: String? = nil,
            allowSystemOverrideForLockedRecipient: String? = nil,
            autoNavigation: String? = nil,
            autoRespondedReason: String? = nil,
            bulkRecipientsUri: String? = nil,
            bulkSendV2Recipient: String? = nil,
            canNotaryCorrectEnvelope: String? = nil,
            canSignOffline: String? = nil,
            clientUserId: String? = nil,
            completedCount: String? = nil,
            consentDetailsList: [Docusign.Esignature.ConsentDetails]? = nil,
            creationReason: String? = nil,
            customFields: [String]? = nil,
            declinedDateTime: String? = nil,
            declinedReason: String? = nil,
            defaultRecipient: String? = nil,
            delegatedBy: Docusign.Esignature.DelegationInfo? = nil,
            delegatedTo: [Docusign.Esignature.DelegationInfo]? = nil,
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
            emailRecipientPostSigningUrl: String? = nil,
            embeddedRecipientStartUrl: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            excludedDocuments: [String]? = nil,
            faxNumber: String? = nil,
            faxNumberMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            firstName: String? = nil,
            firstNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            fullName: String? = nil,
            fullNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            idCheckConfigurationName: String? = nil,
            idCheckConfigurationNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            idCheckInformationInput: Docusign.Esignature.IdCheckInformationInput? = nil,
            identityVerification: Docusign.Esignature.RecipientIdentityVerification? = nil,
            inheritEmailNotificationConfiguration: String? = nil,
            isBulkRecipient: String? = nil,
            isBulkRecipientMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            lastName: String? = nil,
            lastNameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            liveOakStartUrl: String? = nil,
            lockedRecipientPhoneAuthEditable: String? = nil,
            lockedRecipientSmsEditable: String? = nil,
            name: String? = nil,
            nameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            notaryId: String? = nil,
            notarySignerEmailSent: String? = nil,
            notarySigners: [String]? = nil,
            notarySourceType: String? = nil,
            notaryThirdPartyPartner: String? = nil,
            notaryType: String? = nil,
            note: String? = nil,
            noteMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            offlineAttributes: Docusign.Esignature.OfflineAttributes? = nil,
            phoneAuthentication: Docusign.Esignature.RecipientPhoneAuthentication? = nil,
            phoneNumber: Docusign.Esignature.RecipientPhoneNumber? = nil,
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
            self.additionalNotifications = additionalNotifications
            self.agentCanEditEmail = agentCanEditEmail
            self.agentCanEditName = agentCanEditName
            self.allowSystemOverrideForLockedRecipient = allowSystemOverrideForLockedRecipient
            self.autoNavigation = autoNavigation
            self.autoRespondedReason = autoRespondedReason
            self.bulkRecipientsUri = bulkRecipientsUri
            self.bulkSendV2Recipient = bulkSendV2Recipient
            self.canNotaryCorrectEnvelope = canNotaryCorrectEnvelope
            self.canSignOffline = canSignOffline
            self.clientUserId = clientUserId
            self.completedCount = completedCount
            self.consentDetailsList = consentDetailsList
            self.creationReason = creationReason
            self.customFields = customFields
            self.declinedDateTime = declinedDateTime
            self.declinedReason = declinedReason
            self.defaultRecipient = defaultRecipient
            self.delegatedBy = delegatedBy
            self.delegatedTo = delegatedTo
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
            self.emailRecipientPostSigningUrl = emailRecipientPostSigningUrl
            self.embeddedRecipientStartUrl = embeddedRecipientStartUrl
            self.errorDetails = errorDetails
            self.excludedDocuments = excludedDocuments
            self.faxNumber = faxNumber
            self.faxNumberMetadata = faxNumberMetadata
            self.firstName = firstName
            self.firstNameMetadata = firstNameMetadata
            self.fullName = fullName
            self.fullNameMetadata = fullNameMetadata
            self.idCheckConfigurationName = idCheckConfigurationName
            self.idCheckConfigurationNameMetadata = idCheckConfigurationNameMetadata
            self.idCheckInformationInput = idCheckInformationInput
            self.identityVerification = identityVerification
            self.inheritEmailNotificationConfiguration = inheritEmailNotificationConfiguration
            self.isBulkRecipient = isBulkRecipient
            self.isBulkRecipientMetadata = isBulkRecipientMetadata
            self.lastName = lastName
            self.lastNameMetadata = lastNameMetadata
            self.liveOakStartUrl = liveOakStartUrl
            self.lockedRecipientPhoneAuthEditable = lockedRecipientPhoneAuthEditable
            self.lockedRecipientSmsEditable = lockedRecipientSmsEditable
            self.name = name
            self.nameMetadata = nameMetadata
            self.notaryId = notaryId
            self.notarySignerEmailSent = notarySignerEmailSent
            self.notarySigners = notarySigners
            self.notarySourceType = notarySourceType
            self.notaryThirdPartyPartner = notaryThirdPartyPartner
            self.notaryType = notaryType
            self.note = note
            self.noteMetadata = noteMetadata
            self.offlineAttributes = offlineAttributes
            self.phoneAuthentication = phoneAuthentication
            self.phoneNumber = phoneNumber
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
