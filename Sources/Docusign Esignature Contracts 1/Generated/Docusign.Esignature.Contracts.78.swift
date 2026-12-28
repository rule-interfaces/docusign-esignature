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
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Envelopes: Envelopes.Interface, Sendable {
        public protocol Interface {
            var attachments: DocusignEsignatureContracts1.Accounts.Envelopes.Attachments { get }
            var auditEvents: DocusignEsignatureContracts1.Accounts.Envelopes.AuditEvents { get }
            var comments: DocusignEsignatureContracts1.Accounts.Envelopes.Comments { get }
            var customFields: DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields { get }
            var docGenFormFields: DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields { get }
            var documents: DocusignEsignatureContracts1.Accounts.Envelopes.Documents { get }
            var emailSettings: DocusignEsignatureContracts1.Accounts.Envelopes.EmailSettings { get }
            var formData: DocusignEsignatureContracts1.Accounts.Envelopes.FormData { get }
            var htmlDefinitions: DocusignEsignatureContracts1.Accounts.Envelopes.HtmlDefinitions { get }
            var lock: DocusignEsignatureContracts1.Accounts.Envelopes.Lock { get }
            var notification: DocusignEsignatureContracts1.Accounts.Envelopes.Notification { get }
            var recipients: DocusignEsignatureContracts1.Accounts.Envelopes.Recipients { get }
            var shares: DocusignEsignatureContracts1.Accounts.Envelopes.Shares { get }
            var tabsBlob: DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob { get }
            var templates: DocusignEsignatureContracts1.Accounts.Envelopes.Templates { get }
            var views: DocusignEsignatureContracts1.Accounts.Envelopes.Views { get }
            var workflow: DocusignEsignatureContracts1.Accounts.Envelopes.Workflow { get }
            var shared: DocusignEsignatureContracts1.Accounts.Envelopes.Shared { get }
            var status: DocusignEsignatureContracts1.Accounts.Envelopes.Status { get }
            var transferRules: DocusignEsignatureContracts1.Accounts.Envelopes.TransferRules { get }
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopesInformation
            func create(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Request.CreateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeSummary
            func get(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Envelope
            func update(
                accountId: String,
                envelopeId: String,
                _ query: DocusignEsignatureContracts1.Accounts.Envelopes.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeUpdateSummary
            func responsiveHtmlPreview(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Request.ResponsiveHtmlPreview
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitions
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Request.CreateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/shared", "restapi/v2.1/accounts/{}/envelopes/transfer_rules")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/status", "restapi/v2.1/accounts/{}/envelopes/transfer_rules")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.Envelopes.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.ResponsiveHtmlPreview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "responsive_html_preview"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Request.ResponsiveHtmlPreview.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var acStatus: String?
        public var block: String?
        public var cdseMode: String?
        public var continuationToken: String?
        public var count: String?
        public var customField: String?
        public var email: String?
        public var envelopeIds: String?
        public var exclude: String?
        public var folderIds: String?
        public var folderTypes: String?
        public var fromDate: String?
        public var fromToStatus: String?
        public var include: String?
        public var includePurgeInformation: String?
        public var intersectingFolderIds: String?
        public var lastQueriedDate: String?
        public var order: String?
        public var orderBy: String?
        public var powerformids: String?
        public var queryBudget: String?
        public var requesterDateFormat: String?
        public var searchMode: String?
        public var searchText: String?
        public var startPosition: String?
        public var status: String?
        public var toDate: String?
        public var transactionIds: String?
        public var userFilter: String?
        public var userId: String?
        public var userName: String?

        public init(
            acStatus: String? = nil,
            block: String? = nil,
            cdseMode: String? = nil,
            continuationToken: String? = nil,
            count: String? = nil,
            customField: String? = nil,
            email: String? = nil,
            envelopeIds: String? = nil,
            exclude: String? = nil,
            folderIds: String? = nil,
            folderTypes: String? = nil,
            fromDate: String? = nil,
            fromToStatus: String? = nil,
            include: String? = nil,
            includePurgeInformation: String? = nil,
            intersectingFolderIds: String? = nil,
            lastQueriedDate: String? = nil,
            order: String? = nil,
            orderBy: String? = nil,
            powerformids: String? = nil,
            queryBudget: String? = nil,
            requesterDateFormat: String? = nil,
            searchMode: String? = nil,
            searchText: String? = nil,
            startPosition: String? = nil,
            status: String? = nil,
            toDate: String? = nil,
            transactionIds: String? = nil,
            userFilter: String? = nil,
            userId: String? = nil,
            userName: String? = nil
        ) {
            self.acStatus = acStatus
            self.block = block
            self.cdseMode = cdseMode
            self.continuationToken = continuationToken
            self.count = count
            self.customField = customField
            self.email = email
            self.envelopeIds = envelopeIds
            self.exclude = exclude
            self.folderIds = folderIds
            self.folderTypes = folderTypes
            self.fromDate = fromDate
            self.fromToStatus = fromToStatus
            self.include = include
            self.includePurgeInformation = includePurgeInformation
            self.intersectingFolderIds = intersectingFolderIds
            self.lastQueriedDate = lastQueriedDate
            self.order = order
            self.orderBy = orderBy
            self.powerformids = powerformids
            self.queryBudget = queryBudget
            self.requesterDateFormat = requesterDateFormat
            self.searchMode = searchMode
            self.searchText = searchText
            self.startPosition = startPosition
            self.status = status
            self.toDate = toDate
            self.transactionIds = transactionIds
            self.userFilter = userFilter
            self.userId = userId
            self.userName = userName
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var cdseMode: String?
        public var changeRoutingOrder: String?
        public var completedDocumentsOnly: String?
        public var mergeRolesOnDraft: String?

        public init(cdseMode: String? = nil, changeRoutingOrder: String? = nil, completedDocumentsOnly: String? = nil, mergeRolesOnDraft: String? = nil) {
            self.cdseMode = cdseMode
            self.changeRoutingOrder = changeRoutingOrder
            self.completedDocumentsOnly = completedDocumentsOnly
            self.mergeRolesOnDraft = mergeRolesOnDraft
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var advancedUpdate: String?
        public var include: String?
        public var includeAnchorTabLocations: String?
        public var userId: String?

        public init(advancedUpdate: String? = nil, include: String? = nil, includeAnchorTabLocations: String? = nil, userId: String? = nil) {
            self.advancedUpdate = advancedUpdate
            self.include = include
            self.includeAnchorTabLocations = includeAnchorTabLocations
            self.userId = userId
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var advancedUpdate: String?
        public var recycleOnVoid: String?
        public var resendEnvelope: String?

        public init(advancedUpdate: String? = nil, recycleOnVoid: String? = nil, resendEnvelope: String? = nil) {
            self.advancedUpdate = advancedUpdate
            self.recycleOnVoid = recycleOnVoid
            self.resendEnvelope = resendEnvelope
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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

extension DocusignEsignatureContracts1.Accounts.Envelopes.Request {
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
