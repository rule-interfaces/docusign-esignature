import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Envelope: Hashable, Sendable, JSON.Coded {
        @Named("accessControlListBase64")
        public var accessControlListBase64: String?
        @Named("allowComments")
        public var allowComments: String?
        @Named("allowMarkup")
        public var allowMarkup: String?
        @Named("allowReassign")
        public var allowReassign: String?
        @Named("allowViewHistory")
        public var allowViewHistory: String?
        @Named("anySigner")
        public var anySigner: String?
        public var asynchronous: String?
        @Named("attachmentsUri")
        public var attachmentsUri: String?
        @Named("authoritativeCopy")
        public var authoritativeCopy: String?
        @Named("authoritativeCopyDefault")
        public var authoritativeCopyDefault: String?
        @Named("autoNavigation")
        public var autoNavigation: String?
        @Named("brandId")
        public var brandId: String?
        @Named("brandLock")
        public var brandLock: String?
        @Named("burnDefaultTabData")
        public var burnDefaultTabData: String?
        @Named("certificateUri")
        public var certificateUri: String?
        @Named("completedDateTime")
        public var completedDateTime: String?
        @Named("copyRecipientData")
        public var copyRecipientData: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        @Named("customFields")
        public var customFields: Docusign.Esignature.AccountCustomFields?
        @Named("customFieldsUri")
        public var customFieldsUri: String?
        @Named("declinedDateTime")
        public var declinedDateTime: String?
        @Named("deletedDateTime")
        public var deletedDateTime: String?
        @Named("deliveredDateTime")
        public var deliveredDateTime: String?
        @Named("disableResponsiveDocument")
        public var disableResponsiveDocument: String?
        @Named("documentBase64")
        public var documentBase64: String?
        @Named("documentsCombinedUri")
        public var documentsCombinedUri: String?
        @Named("documentsUri")
        public var documentsUri: String?
        @Named("emailBlurb")
        public var emailBlurb: String?
        @Named("emailSettings")
        public var emailSettings: Docusign.Esignature.EmailSettings?
        @Named("emailSubject")
        public var emailSubject: String?
        @Named("enableWetSign")
        public var enableWetSign: String?
        @Named("enforceSignerVisibility")
        public var enforceSignerVisibility: String?
        @Named("envelopeAttachments")
        public var envelopeAttachments: [Docusign.Esignature.Attachment]?
        @Named("envelopeCustomMetadata")
        public var envelopeCustomMetadata: Docusign.Esignature.EnvelopeCustomMetadata?
        @Named("envelopeDocuments")
        public var envelopeDocuments: [Docusign.Esignature.EnvelopeDocument]?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("envelopeIdStamping")
        public var envelopeIdStamping: String?
        @Named("envelopeLocation")
        public var envelopeLocation: String?
        @Named("envelopeMetadata")
        public var envelopeMetadata: Docusign.Esignature.EnvelopeMetadata?
        @Named("envelopeUri")
        public var envelopeUri: String?
        @Named("expireAfter")
        public var expireAfter: String?
        @Named("expireDateTime")
        public var expireDateTime: String?
        @Named("expireEnabled")
        public var expireEnabled: String?
        @Named("externalEnvelopeId")
        public var externalEnvelopeId: String?
        public var folders: [Docusign.Esignature.Folder]?
        @Named("hasComments")
        public var hasComments: String?
        @Named("hasFormDataChanged")
        public var hasFormDataChanged: String?
        @Named("hasWavFile")
        public var hasWavFile: String?
        public var holder: String?
        @Named("initialSentDateTime")
        public var initialSentDateTime: String?
        @Named("is21CFRPart11")
        public var is21CfrPart11: String?
        @Named("isDynamicEnvelope")
        public var isDynamicEnvelope: String?
        @Named("isSignatureProviderEnvelope")
        public var isSignatureProviderEnvelope: String?
        @Named("isTicketRelatedEnvelope")
        public var isTicketRelatedEnvelope: String?
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: String?
        public var location: String?
        @Named("lockInformation")
        public var lockInformation: Docusign.Esignature.EnvelopeLocks?
        @Named("messageLock")
        public var messageLock: String?
        public var notification: Docusign.Esignature.Notification?
        @Named("notificationUri")
        public var notificationUri: String?
        @Named("powerForm")
        public var powerForm: Docusign.Esignature.PowerForm?
        @Named("purgeCompletedDate")
        public var purgeCompletedDate: String?
        @Named("purgeRequestDate")
        public var purgeRequestDate: String?
        @Named("purgeState")
        public var purgeState: String?
        public var recipients: Docusign.Esignature.EnvelopeRecipients?
        @Named("recipientsLock")
        public var recipientsLock: String?
        @Named("recipientsUri")
        public var recipientsUri: String?
        public var sender: Docusign.Esignature.UserInfo?
        @Named("sentDateTime")
        public var sentDateTime: String?
        @Named("signerCanSignOnMobile")
        public var signerCanSignOnMobile: String?
        @Named("signingLocation")
        public var signingLocation: String?
        public var status: String?
        @Named("statusChangedDateTime")
        public var statusChangedDateTime: String?
        @Named("templatesUri")
        public var templatesUri: String?
        @Named("transactionId")
        public var transactionId: String?
        @Named("useDisclosure")
        public var useDisclosure: String?
        @Named("uSigState")
        public var uSigState: String?
        @Named("voidedDateTime")
        public var voidedDateTime: String?
        @Named("voidedReason")
        public var voidedReason: String?
        public var workflow: Docusign.Esignature.Workflow?

        @inline(never)
        public init(
            accessControlListBase64: String? = nil,
            allowComments: String? = nil,
            allowMarkup: String? = nil,
            allowReassign: String? = nil,
            allowViewHistory: String? = nil,
            anySigner: String? = nil,
            asynchronous: String? = nil,
            attachmentsUri: String? = nil,
            authoritativeCopy: String? = nil,
            authoritativeCopyDefault: String? = nil,
            autoNavigation: String? = nil,
            brandId: String? = nil,
            brandLock: String? = nil,
            burnDefaultTabData: String? = nil,
            certificateUri: String? = nil,
            completedDateTime: String? = nil,
            copyRecipientData: String? = nil,
            createdDateTime: String? = nil,
            customFields: Docusign.Esignature.AccountCustomFields? = nil,
            customFieldsUri: String? = nil,
            declinedDateTime: String? = nil,
            deletedDateTime: String? = nil,
            deliveredDateTime: String? = nil,
            disableResponsiveDocument: String? = nil,
            documentBase64: String? = nil,
            documentsCombinedUri: String? = nil,
            documentsUri: String? = nil,
            emailBlurb: String? = nil,
            emailSettings: Docusign.Esignature.EmailSettings? = nil,
            emailSubject: String? = nil,
            enableWetSign: String? = nil,
            enforceSignerVisibility: String? = nil,
            envelopeAttachments: [Docusign.Esignature.Attachment]? = nil,
            envelopeCustomMetadata: Docusign.Esignature.EnvelopeCustomMetadata? = nil,
            envelopeDocuments: [Docusign.Esignature.EnvelopeDocument]? = nil,
            envelopeId: String? = nil,
            envelopeIdStamping: String? = nil,
            envelopeLocation: String? = nil,
            envelopeMetadata: Docusign.Esignature.EnvelopeMetadata? = nil,
            envelopeUri: String? = nil,
            expireAfter: String? = nil,
            expireDateTime: String? = nil,
            expireEnabled: String? = nil,
            externalEnvelopeId: String? = nil,
            folders: [Docusign.Esignature.Folder]? = nil,
            hasComments: String? = nil,
            hasFormDataChanged: String? = nil,
            hasWavFile: String? = nil,
            holder: String? = nil,
            initialSentDateTime: String? = nil,
            is21CfrPart11: String? = nil,
            isDynamicEnvelope: String? = nil,
            isSignatureProviderEnvelope: String? = nil,
            isTicketRelatedEnvelope: String? = nil,
            lastModifiedDateTime: String? = nil,
            location: String? = nil,
            lockInformation: Docusign.Esignature.EnvelopeLocks? = nil,
            messageLock: String? = nil,
            notification: Docusign.Esignature.Notification? = nil,
            notificationUri: String? = nil,
            powerForm: Docusign.Esignature.PowerForm? = nil,
            purgeCompletedDate: String? = nil,
            purgeRequestDate: String? = nil,
            purgeState: String? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            recipientsLock: String? = nil,
            recipientsUri: String? = nil,
            sender: Docusign.Esignature.UserInfo? = nil,
            sentDateTime: String? = nil,
            signerCanSignOnMobile: String? = nil,
            signingLocation: String? = nil,
            status: String? = nil,
            statusChangedDateTime: String? = nil,
            templatesUri: String? = nil,
            transactionId: String? = nil,
            useDisclosure: String? = nil,
            uSigState: String? = nil,
            voidedDateTime: String? = nil,
            voidedReason: String? = nil,
            workflow: Docusign.Esignature.Workflow? = nil
        ) {
            self.accessControlListBase64 = accessControlListBase64
            self.allowComments = allowComments
            self.allowMarkup = allowMarkup
            self.allowReassign = allowReassign
            self.allowViewHistory = allowViewHistory
            self.anySigner = anySigner
            self.asynchronous = asynchronous
            self.attachmentsUri = attachmentsUri
            self.authoritativeCopy = authoritativeCopy
            self.authoritativeCopyDefault = authoritativeCopyDefault
            self.autoNavigation = autoNavigation
            self.brandId = brandId
            self.brandLock = brandLock
            self.burnDefaultTabData = burnDefaultTabData
            self.certificateUri = certificateUri
            self.completedDateTime = completedDateTime
            self.copyRecipientData = copyRecipientData
            self.createdDateTime = createdDateTime
            self.customFields = customFields
            self.customFieldsUri = customFieldsUri
            self.declinedDateTime = declinedDateTime
            self.deletedDateTime = deletedDateTime
            self.deliveredDateTime = deliveredDateTime
            self.disableResponsiveDocument = disableResponsiveDocument
            self.documentBase64 = documentBase64
            self.documentsCombinedUri = documentsCombinedUri
            self.documentsUri = documentsUri
            self.emailBlurb = emailBlurb
            self.emailSettings = emailSettings
            self.emailSubject = emailSubject
            self.enableWetSign = enableWetSign
            self.enforceSignerVisibility = enforceSignerVisibility
            self.envelopeAttachments = envelopeAttachments
            self.envelopeCustomMetadata = envelopeCustomMetadata
            self.envelopeDocuments = envelopeDocuments
            self.envelopeId = envelopeId
            self.envelopeIdStamping = envelopeIdStamping
            self.envelopeLocation = envelopeLocation
            self.envelopeMetadata = envelopeMetadata
            self.envelopeUri = envelopeUri
            self.expireAfter = expireAfter
            self.expireDateTime = expireDateTime
            self.expireEnabled = expireEnabled
            self.externalEnvelopeId = externalEnvelopeId
            self.folders = folders
            self.hasComments = hasComments
            self.hasFormDataChanged = hasFormDataChanged
            self.hasWavFile = hasWavFile
            self.holder = holder
            self.initialSentDateTime = initialSentDateTime
            self.is21CfrPart11 = is21CfrPart11
            self.isDynamicEnvelope = isDynamicEnvelope
            self.isSignatureProviderEnvelope = isSignatureProviderEnvelope
            self.isTicketRelatedEnvelope = isTicketRelatedEnvelope
            self.lastModifiedDateTime = lastModifiedDateTime
            self.location = location
            self.lockInformation = lockInformation
            self.messageLock = messageLock
            self.notification = notification
            self.notificationUri = notificationUri
            self.powerForm = powerForm
            self.purgeCompletedDate = purgeCompletedDate
            self.purgeRequestDate = purgeRequestDate
            self.purgeState = purgeState
            self.recipients = recipients
            self.recipientsLock = recipientsLock
            self.recipientsUri = recipientsUri
            self.sender = sender
            self.sentDateTime = sentDateTime
            self.signerCanSignOnMobile = signerCanSignOnMobile
            self.signingLocation = signingLocation
            self.status = status
            self.statusChangedDateTime = statusChangedDateTime
            self.templatesUri = templatesUri
            self.transactionId = transactionId
            self.useDisclosure = useDisclosure
            self.uSigState = uSigState
            self.voidedDateTime = voidedDateTime
            self.voidedReason = voidedReason
            self.workflow = workflow
        }
    }
}
