public import Byte
import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts2.Accounts.Templates {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            var fields: DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields { get }
            var htmlDefinitions: DocusignEsignatureContracts2.Accounts.Templates.Documents.HtmlDefinitions { get }
            var pages: DocusignEsignatureContracts2.Accounts.Templates.Documents.Pages { get }
            var tabs: DocusignEsignatureContracts2.Accounts.Templates.Documents.Tabs { get }
            func list(
                accountId: String,
                templateId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentsResult
            func update(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentsResult
            func delete(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateDocumentsResult
            func get(
                accountId: String,
                templateId: String,
                documentId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(
                accountId: String,
                templateId: String,
                documentId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdDocumentIdQuery,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdDocumentId
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocument
            func responsiveHtmlPreview(
                accountId: String,
                templateId: String,
                documentId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.ResponsiveHtmlPreview
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitions
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.UpdateAccountIdTemplateIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/pdf"))
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "pdf"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.UpdateAccountIdTemplateIdDocumentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdDocumentIdQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.UpdateAccountIdTemplateIdDocumentId.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.ResponsiveHtmlPreview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "documents"
        \.documentId
        "responsive_html_preview"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Documents.Request.ResponsiveHtmlPreview.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeAgreementType: String?
        public var includeIsEdited: String?
        public var includeTabs: String?

        public init(includeAgreementType: String? = nil, includeIsEdited: String? = nil, includeTabs: String? = nil) {
            self.includeAgreementType = includeAgreementType
            self.includeIsEdited = includeIsEdited
            self.includeTabs = includeTabs
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdTemplateIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("accessControlListBase64")
        public var accessControlListBase64: String?
        public var accessibility: String?
        @Named("allowComments")
        public var allowComments: String?
        @Named("allowMarkup")
        public var allowMarkup: String?
        @Named("allowReassign")
        public var allowReassign: String?
        @Named("allowRecipientRecursion")
        public var allowRecipientRecursion: String?
        @Named("allowViewHistory")
        public var allowViewHistory: String?
        @Named("anySigner")
        public var anySigner: String?
        public var asynchronous: String?
        public var attachments: [Docusign.Esignature.Attachment]?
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
        @Named("compositeTemplates")
        public var compositeTemplates: [Docusign.Esignature.CompositeTemplate]?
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
        public var documents: [Docusign.Esignature.Document]?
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
        @Named("eventNotification")
        public var eventNotification: Docusign.Esignature.EventNotification?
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
        public var password: String?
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
        @Named("recipientViewRequest")
        public var recipientViewRequest: Docusign.Esignature.RecipientViewRequest?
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
        @Named("templateId")
        public var templateId: String?
        @Named("templateRoles")
        public var templateRoles: [Docusign.Esignature.TemplateRole]?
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
            accessibility: String? = nil,
            allowComments: String? = nil,
            allowMarkup: String? = nil,
            allowReassign: String? = nil,
            allowRecipientRecursion: String? = nil,
            allowViewHistory: String? = nil,
            anySigner: String? = nil,
            asynchronous: String? = nil,
            attachments: [Docusign.Esignature.Attachment]? = nil,
            attachmentsUri: String? = nil,
            authoritativeCopy: String? = nil,
            authoritativeCopyDefault: String? = nil,
            autoNavigation: String? = nil,
            brandId: String? = nil,
            brandLock: String? = nil,
            burnDefaultTabData: String? = nil,
            certificateUri: String? = nil,
            completedDateTime: String? = nil,
            compositeTemplates: [Docusign.Esignature.CompositeTemplate]? = nil,
            copyRecipientData: String? = nil,
            createdDateTime: String? = nil,
            customFields: Docusign.Esignature.AccountCustomFields? = nil,
            customFieldsUri: String? = nil,
            declinedDateTime: String? = nil,
            deletedDateTime: String? = nil,
            deliveredDateTime: String? = nil,
            disableResponsiveDocument: String? = nil,
            documentBase64: String? = nil,
            documents: [Docusign.Esignature.Document]? = nil,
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
            eventNotification: Docusign.Esignature.EventNotification? = nil,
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
            password: String? = nil,
            powerForm: Docusign.Esignature.PowerForm? = nil,
            purgeCompletedDate: String? = nil,
            purgeRequestDate: String? = nil,
            purgeState: String? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            recipientsLock: String? = nil,
            recipientsUri: String? = nil,
            recipientViewRequest: Docusign.Esignature.RecipientViewRequest? = nil,
            sender: Docusign.Esignature.UserInfo? = nil,
            sentDateTime: String? = nil,
            signerCanSignOnMobile: String? = nil,
            signingLocation: String? = nil,
            status: String? = nil,
            statusChangedDateTime: String? = nil,
            templateId: String? = nil,
            templateRoles: [Docusign.Esignature.TemplateRole]? = nil,
            templatesUri: String? = nil,
            transactionId: String? = nil,
            useDisclosure: String? = nil,
            uSigState: String? = nil,
            voidedDateTime: String? = nil,
            voidedReason: String? = nil,
            workflow: Docusign.Esignature.Workflow? = nil
        ) {
            self.accessControlListBase64 = accessControlListBase64
            self.accessibility = accessibility
            self.allowComments = allowComments
            self.allowMarkup = allowMarkup
            self.allowReassign = allowReassign
            self.allowRecipientRecursion = allowRecipientRecursion
            self.allowViewHistory = allowViewHistory
            self.anySigner = anySigner
            self.asynchronous = asynchronous
            self.attachments = attachments
            self.attachmentsUri = attachmentsUri
            self.authoritativeCopy = authoritativeCopy
            self.authoritativeCopyDefault = authoritativeCopyDefault
            self.autoNavigation = autoNavigation
            self.brandId = brandId
            self.brandLock = brandLock
            self.burnDefaultTabData = burnDefaultTabData
            self.certificateUri = certificateUri
            self.completedDateTime = completedDateTime
            self.compositeTemplates = compositeTemplates
            self.copyRecipientData = copyRecipientData
            self.createdDateTime = createdDateTime
            self.customFields = customFields
            self.customFieldsUri = customFieldsUri
            self.declinedDateTime = declinedDateTime
            self.deletedDateTime = deletedDateTime
            self.deliveredDateTime = deliveredDateTime
            self.disableResponsiveDocument = disableResponsiveDocument
            self.documentBase64 = documentBase64
            self.documents = documents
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
            self.eventNotification = eventNotification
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
            self.password = password
            self.powerForm = powerForm
            self.purgeCompletedDate = purgeCompletedDate
            self.purgeRequestDate = purgeRequestDate
            self.purgeState = purgeState
            self.recipients = recipients
            self.recipientsLock = recipientsLock
            self.recipientsUri = recipientsUri
            self.recipientViewRequest = recipientViewRequest
            self.sender = sender
            self.sentDateTime = sentDateTime
            self.signerCanSignOnMobile = signerCanSignOnMobile
            self.signingLocation = signingLocation
            self.status = status
            self.statusChangedDateTime = statusChangedDateTime
            self.templateId = templateId
            self.templateRoles = templateRoles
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

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("accessControlListBase64")
        public var accessControlListBase64: String?
        public var accessibility: String?
        @Named("allowComments")
        public var allowComments: String?
        @Named("allowMarkup")
        public var allowMarkup: String?
        @Named("allowReassign")
        public var allowReassign: String?
        @Named("allowRecipientRecursion")
        public var allowRecipientRecursion: String?
        @Named("allowViewHistory")
        public var allowViewHistory: String?
        @Named("anySigner")
        public var anySigner: String?
        public var asynchronous: String?
        public var attachments: [Docusign.Esignature.Attachment]?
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
        @Named("compositeTemplates")
        public var compositeTemplates: [Docusign.Esignature.CompositeTemplate]?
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
        public var documents: [Docusign.Esignature.Document]?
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
        @Named("eventNotification")
        public var eventNotification: Docusign.Esignature.EventNotification?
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
        public var password: String?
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
        @Named("recipientViewRequest")
        public var recipientViewRequest: Docusign.Esignature.RecipientViewRequest?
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
        @Named("templateId")
        public var templateId: String?
        @Named("templateRoles")
        public var templateRoles: [Docusign.Esignature.TemplateRole]?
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
            accessibility: String? = nil,
            allowComments: String? = nil,
            allowMarkup: String? = nil,
            allowReassign: String? = nil,
            allowRecipientRecursion: String? = nil,
            allowViewHistory: String? = nil,
            anySigner: String? = nil,
            asynchronous: String? = nil,
            attachments: [Docusign.Esignature.Attachment]? = nil,
            attachmentsUri: String? = nil,
            authoritativeCopy: String? = nil,
            authoritativeCopyDefault: String? = nil,
            autoNavigation: String? = nil,
            brandId: String? = nil,
            brandLock: String? = nil,
            burnDefaultTabData: String? = nil,
            certificateUri: String? = nil,
            completedDateTime: String? = nil,
            compositeTemplates: [Docusign.Esignature.CompositeTemplate]? = nil,
            copyRecipientData: String? = nil,
            createdDateTime: String? = nil,
            customFields: Docusign.Esignature.AccountCustomFields? = nil,
            customFieldsUri: String? = nil,
            declinedDateTime: String? = nil,
            deletedDateTime: String? = nil,
            deliveredDateTime: String? = nil,
            disableResponsiveDocument: String? = nil,
            documentBase64: String? = nil,
            documents: [Docusign.Esignature.Document]? = nil,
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
            eventNotification: Docusign.Esignature.EventNotification? = nil,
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
            password: String? = nil,
            powerForm: Docusign.Esignature.PowerForm? = nil,
            purgeCompletedDate: String? = nil,
            purgeRequestDate: String? = nil,
            purgeState: String? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            recipientsLock: String? = nil,
            recipientsUri: String? = nil,
            recipientViewRequest: Docusign.Esignature.RecipientViewRequest? = nil,
            sender: Docusign.Esignature.UserInfo? = nil,
            sentDateTime: String? = nil,
            signerCanSignOnMobile: String? = nil,
            signingLocation: String? = nil,
            status: String? = nil,
            statusChangedDateTime: String? = nil,
            templateId: String? = nil,
            templateRoles: [Docusign.Esignature.TemplateRole]? = nil,
            templatesUri: String? = nil,
            transactionId: String? = nil,
            useDisclosure: String? = nil,
            uSigState: String? = nil,
            voidedDateTime: String? = nil,
            voidedReason: String? = nil,
            workflow: Docusign.Esignature.Workflow? = nil
        ) {
            self.accessControlListBase64 = accessControlListBase64
            self.accessibility = accessibility
            self.allowComments = allowComments
            self.allowMarkup = allowMarkup
            self.allowReassign = allowReassign
            self.allowRecipientRecursion = allowRecipientRecursion
            self.allowViewHistory = allowViewHistory
            self.anySigner = anySigner
            self.asynchronous = asynchronous
            self.attachments = attachments
            self.attachmentsUri = attachmentsUri
            self.authoritativeCopy = authoritativeCopy
            self.authoritativeCopyDefault = authoritativeCopyDefault
            self.autoNavigation = autoNavigation
            self.brandId = brandId
            self.brandLock = brandLock
            self.burnDefaultTabData = burnDefaultTabData
            self.certificateUri = certificateUri
            self.completedDateTime = completedDateTime
            self.compositeTemplates = compositeTemplates
            self.copyRecipientData = copyRecipientData
            self.createdDateTime = createdDateTime
            self.customFields = customFields
            self.customFieldsUri = customFieldsUri
            self.declinedDateTime = declinedDateTime
            self.deletedDateTime = deletedDateTime
            self.deliveredDateTime = deliveredDateTime
            self.disableResponsiveDocument = disableResponsiveDocument
            self.documentBase64 = documentBase64
            self.documents = documents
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
            self.eventNotification = eventNotification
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
            self.password = password
            self.powerForm = powerForm
            self.purgeCompletedDate = purgeCompletedDate
            self.purgeRequestDate = purgeRequestDate
            self.purgeState = purgeState
            self.recipients = recipients
            self.recipientsLock = recipientsLock
            self.recipientsUri = recipientsUri
            self.recipientViewRequest = recipientViewRequest
            self.sender = sender
            self.sentDateTime = sentDateTime
            self.signerCanSignOnMobile = signerCanSignOnMobile
            self.signingLocation = signingLocation
            self.status = status
            self.statusChangedDateTime = statusChangedDateTime
            self.templateId = templateId
            self.templateRoles = templateRoles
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

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var encrypt: String?
        public var fileType: String?
        public var showChanges: String?

        public init(encrypt: String? = nil, fileType: String? = nil, showChanges: String? = nil) {
            self.encrypt = encrypt
            self.fileType = fileType
            self.showChanges = showChanges
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdTemplateIdDocumentIdQuery: Hashable, Sendable, Form.Coded {
        public var isEnvelopeDefinition: String?

        public init(isEnvelopeDefinition: String? = nil) {
            self.isEnvelopeDefinition = isEnvelopeDefinition
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdTemplateIdDocumentId: Hashable, Sendable, JSON.Coded {
        @Named("accessControlListBase64")
        public var accessControlListBase64: String?
        public var accessibility: String?
        @Named("allowComments")
        public var allowComments: String?
        @Named("allowMarkup")
        public var allowMarkup: String?
        @Named("allowReassign")
        public var allowReassign: String?
        @Named("allowRecipientRecursion")
        public var allowRecipientRecursion: String?
        @Named("allowViewHistory")
        public var allowViewHistory: String?
        @Named("anySigner")
        public var anySigner: String?
        public var asynchronous: String?
        public var attachments: [Docusign.Esignature.Attachment]?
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
        @Named("compositeTemplates")
        public var compositeTemplates: [Docusign.Esignature.CompositeTemplate]?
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
        public var documents: [Docusign.Esignature.Document]?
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
        @Named("eventNotification")
        public var eventNotification: Docusign.Esignature.EventNotification?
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
        public var password: String?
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
        @Named("recipientViewRequest")
        public var recipientViewRequest: Docusign.Esignature.RecipientViewRequest?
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
        @Named("templateId")
        public var templateId: String?
        @Named("templateRoles")
        public var templateRoles: [Docusign.Esignature.TemplateRole]?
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
            accessibility: String? = nil,
            allowComments: String? = nil,
            allowMarkup: String? = nil,
            allowReassign: String? = nil,
            allowRecipientRecursion: String? = nil,
            allowViewHistory: String? = nil,
            anySigner: String? = nil,
            asynchronous: String? = nil,
            attachments: [Docusign.Esignature.Attachment]? = nil,
            attachmentsUri: String? = nil,
            authoritativeCopy: String? = nil,
            authoritativeCopyDefault: String? = nil,
            autoNavigation: String? = nil,
            brandId: String? = nil,
            brandLock: String? = nil,
            burnDefaultTabData: String? = nil,
            certificateUri: String? = nil,
            completedDateTime: String? = nil,
            compositeTemplates: [Docusign.Esignature.CompositeTemplate]? = nil,
            copyRecipientData: String? = nil,
            createdDateTime: String? = nil,
            customFields: Docusign.Esignature.AccountCustomFields? = nil,
            customFieldsUri: String? = nil,
            declinedDateTime: String? = nil,
            deletedDateTime: String? = nil,
            deliveredDateTime: String? = nil,
            disableResponsiveDocument: String? = nil,
            documentBase64: String? = nil,
            documents: [Docusign.Esignature.Document]? = nil,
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
            eventNotification: Docusign.Esignature.EventNotification? = nil,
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
            password: String? = nil,
            powerForm: Docusign.Esignature.PowerForm? = nil,
            purgeCompletedDate: String? = nil,
            purgeRequestDate: String? = nil,
            purgeState: String? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            recipientsLock: String? = nil,
            recipientsUri: String? = nil,
            recipientViewRequest: Docusign.Esignature.RecipientViewRequest? = nil,
            sender: Docusign.Esignature.UserInfo? = nil,
            sentDateTime: String? = nil,
            signerCanSignOnMobile: String? = nil,
            signingLocation: String? = nil,
            status: String? = nil,
            statusChangedDateTime: String? = nil,
            templateId: String? = nil,
            templateRoles: [Docusign.Esignature.TemplateRole]? = nil,
            templatesUri: String? = nil,
            transactionId: String? = nil,
            useDisclosure: String? = nil,
            uSigState: String? = nil,
            voidedDateTime: String? = nil,
            voidedReason: String? = nil,
            workflow: Docusign.Esignature.Workflow? = nil
        ) {
            self.accessControlListBase64 = accessControlListBase64
            self.accessibility = accessibility
            self.allowComments = allowComments
            self.allowMarkup = allowMarkup
            self.allowReassign = allowReassign
            self.allowRecipientRecursion = allowRecipientRecursion
            self.allowViewHistory = allowViewHistory
            self.anySigner = anySigner
            self.asynchronous = asynchronous
            self.attachments = attachments
            self.attachmentsUri = attachmentsUri
            self.authoritativeCopy = authoritativeCopy
            self.authoritativeCopyDefault = authoritativeCopyDefault
            self.autoNavigation = autoNavigation
            self.brandId = brandId
            self.brandLock = brandLock
            self.burnDefaultTabData = burnDefaultTabData
            self.certificateUri = certificateUri
            self.completedDateTime = completedDateTime
            self.compositeTemplates = compositeTemplates
            self.copyRecipientData = copyRecipientData
            self.createdDateTime = createdDateTime
            self.customFields = customFields
            self.customFieldsUri = customFieldsUri
            self.declinedDateTime = declinedDateTime
            self.deletedDateTime = deletedDateTime
            self.deliveredDateTime = deliveredDateTime
            self.disableResponsiveDocument = disableResponsiveDocument
            self.documentBase64 = documentBase64
            self.documents = documents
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
            self.eventNotification = eventNotification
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
            self.password = password
            self.powerForm = powerForm
            self.purgeCompletedDate = purgeCompletedDate
            self.purgeRequestDate = purgeRequestDate
            self.purgeState = purgeState
            self.recipients = recipients
            self.recipientsLock = recipientsLock
            self.recipientsUri = recipientsUri
            self.recipientViewRequest = recipientViewRequest
            self.sender = sender
            self.sentDateTime = sentDateTime
            self.signerCanSignOnMobile = signerCanSignOnMobile
            self.signingLocation = signingLocation
            self.status = status
            self.statusChangedDateTime = statusChangedDateTime
            self.templateId = templateId
            self.templateRoles = templateRoles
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

extension DocusignEsignatureContracts2.Accounts.Templates.Documents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponsiveHtmlPreview: Hashable, Sendable, JSON.Coded {
        @Named("displayAnchorPrefix")
        public var displayAnchorPrefix: String?
        @Named("displayAnchors")
        public var displayAnchors: [Docusign.Esignature.DocumentHtmlDisplayAnchor]?
        @Named("displayOrder")
        public var displayOrder: String?
        @Named("displayPageNumber")
        public var displayPageNumber: String?
        @Named("documentGuid")
        public var documentGuid: String?
        @Named("documentId")
        public var documentId: String?
        @Named("headerLabel")
        public var headerLabel: String?
        @Named("maxScreenWidth")
        public var maxScreenWidth: String?
        @Named("removeEmptyTags")
        public var removeEmptyTags: String?
        @Named("showMobileOptimizedToggle")
        public var showMobileOptimizedToggle: String?
        public var source: String?

        public init(
            displayAnchorPrefix: String? = nil,
            displayAnchors: [Docusign.Esignature.DocumentHtmlDisplayAnchor]? = nil,
            displayOrder: String? = nil,
            displayPageNumber: String? = nil,
            documentGuid: String? = nil,
            documentId: String? = nil,
            headerLabel: String? = nil,
            maxScreenWidth: String? = nil,
            removeEmptyTags: String? = nil,
            showMobileOptimizedToggle: String? = nil,
            source: String? = nil
        ) {
            self.displayAnchorPrefix = displayAnchorPrefix
            self.displayAnchors = displayAnchors
            self.displayOrder = displayOrder
            self.displayPageNumber = displayPageNumber
            self.documentGuid = documentGuid
            self.documentId = documentId
            self.headerLabel = headerLabel
            self.maxScreenWidth = maxScreenWidth
            self.removeEmptyTags = removeEmptyTags
            self.showMobileOptimizedToggle = showMobileOptimizedToggle
            self.source = source
        }
    }
}
