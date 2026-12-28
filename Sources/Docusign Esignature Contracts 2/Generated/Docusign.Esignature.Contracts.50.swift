import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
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

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            var customFields: DocusignEsignatureContracts2.Accounts.Templates.CustomFields { get }
            var documents: DocusignEsignatureContracts2.Accounts.Templates.Documents { get }
            var htmlDefinitions: DocusignEsignatureContracts2.Accounts.Templates.HtmlDefinitions { get }
            var lock: DocusignEsignatureContracts2.Accounts.Templates.Lock { get }
            var notification: DocusignEsignatureContracts2.Accounts.Templates.Notification { get }
            var recipients: DocusignEsignatureContracts2.Accounts.Templates.Recipients { get }
            var views: DocusignEsignatureContracts2.Accounts.Templates.Views { get }
            var workflow: DocusignEsignatureContracts2.Accounts.Templates.Workflow { get }
            var autoMatch: DocusignEsignatureContracts2.Accounts.Templates.AutoMatch { get }
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTemplateResults
            func create(accountId: String, _ request: DocusignEsignatureContracts2.Accounts.Templates.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateSummary
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Request.UpdateAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateAutoMatchList
            func get(
                accountId: String,
                templateId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Templates.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeTemplate
            func update(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Request.UpdateAccountIdTemplateIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.TemplateUpdateSummary
            func update(
                accountId: String,
                templateId: String,
                templatePart: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Request.UpdateAccountIdTemplateIdTemplatePart
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation
            func delete(
                accountId: String,
                templateId: String,
                templatePart: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Request.Delete
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.GroupInformation
            func responsiveHtmlPreview(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Request.ResponsiveHtmlPreview
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentHtmlDefinitions
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Request.UpdateAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Templates.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdTemplateIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/templates/auto_match")
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Request.UpdateAccountIdTemplateIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.UpdateAccountIdTemplateIdTemplatePart: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except(
            "restapi/v2.1/accounts/{}/templates/{}/custom_fields",
            "restapi/v2.1/accounts/{}/templates/{}/documents",
            "restapi/v2.1/accounts/{}/templates/{}/lock",
            "restapi/v2.1/accounts/{}/templates/{}/notification",
            "restapi/v2.1/accounts/{}/templates/{}/recipients",
            "restapi/v2.1/accounts/{}/templates/{}/workflow"
        )
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        \.templatePart
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Request.UpdateAccountIdTemplateIdTemplatePart.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except(
            "restapi/v2.1/accounts/{}/templates/{}/custom_fields",
            "restapi/v2.1/accounts/{}/templates/{}/documents",
            "restapi/v2.1/accounts/{}/templates/{}/lock",
            "restapi/v2.1/accounts/{}/templates/{}/recipients",
            "restapi/v2.1/accounts/{}/templates/{}/workflow"
        )
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        \.templatePart
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Request.Delete.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.ResponsiveHtmlPreview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "responsive_html_preview"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Request.ResponsiveHtmlPreview.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var createdFromDate: String?
        public var createdToDate: String?
        public var folderIds: String?
        public var folderTypes: String?
        public var fromDate: String?
        public var include: String?
        public var isDeletedTemplateOnly: String?
        public var isDownload: String?
        public var linkConfigurationId: String?
        public var modifiedFromDate: String?
        public var modifiedToDate: String?
        public var order: String?
        public var orderBy: String?
        public var searchFields: String?
        public var searchText: String?
        public var sharedByMe: String?
        public var startPosition: String?
        public var templateIds: String?
        public var toDate: String?
        public var usedFromDate: String?
        public var usedToDate: String?
        public var userFilter: String?
        public var userId: String?

        public init(
            count: String? = nil,
            createdFromDate: String? = nil,
            createdToDate: String? = nil,
            folderIds: String? = nil,
            folderTypes: String? = nil,
            fromDate: String? = nil,
            include: String? = nil,
            isDeletedTemplateOnly: String? = nil,
            isDownload: String? = nil,
            linkConfigurationId: String? = nil,
            modifiedFromDate: String? = nil,
            modifiedToDate: String? = nil,
            order: String? = nil,
            orderBy: String? = nil,
            searchFields: String? = nil,
            searchText: String? = nil,
            sharedByMe: String? = nil,
            startPosition: String? = nil,
            templateIds: String? = nil,
            toDate: String? = nil,
            usedFromDate: String? = nil,
            usedToDate: String? = nil,
            userFilter: String? = nil,
            userId: String? = nil
        ) {
            self.count = count
            self.createdFromDate = createdFromDate
            self.createdToDate = createdToDate
            self.folderIds = folderIds
            self.folderTypes = folderTypes
            self.fromDate = fromDate
            self.include = include
            self.isDeletedTemplateOnly = isDeletedTemplateOnly
            self.isDownload = isDownload
            self.linkConfigurationId = linkConfigurationId
            self.modifiedFromDate = modifiedFromDate
            self.modifiedToDate = modifiedToDate
            self.order = order
            self.orderBy = orderBy
            self.searchFields = searchFields
            self.searchText = searchText
            self.sharedByMe = sharedByMe
            self.startPosition = startPosition
            self.templateIds = templateIds
            self.toDate = toDate
            self.usedFromDate = usedFromDate
            self.usedToDate = usedToDate
            self.userFilter = userFilter
            self.userId = userId
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        @Named("autoMatch")
        public var autoMatch: String?
        @Named("autoMatchSpecifiedByUser")
        public var autoMatchSpecifiedByUser: String?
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
        public var created: String?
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
        public var description: String?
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
        @Named("expireAfter")
        public var expireAfter: String?
        @Named("expireDateTime")
        public var expireDateTime: String?
        @Named("expireEnabled")
        public var expireEnabled: String?
        @Named("externalEnvelopeId")
        public var externalEnvelopeId: String?
        @Named("favoritedByMe")
        public var favoritedByMe: String?
        @Named("folderId")
        public var folderId: String?
        @Named("folderIds")
        public var folderIds: [String]?
        @Named("folderName")
        public var folderName: String?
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
        @Named("isAceGenTemplate")
        public var isAceGenTemplate: String?
        @Named("isDocGenTemplate")
        public var isDocGenTemplate: String?
        @Named("isDynamicEnvelope")
        public var isDynamicEnvelope: String?
        @Named("isSignatureProviderEnvelope")
        public var isSignatureProviderEnvelope: String?
        @Named("isTicketRelatedEnvelope")
        public var isTicketRelatedEnvelope: String?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedBy")
        public var lastModifiedBy: Docusign.Esignature.UserInfo?
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: String?
        @Named("lastUsed")
        public var lastUsed: String?
        public var location: String?
        @Named("lockInformation")
        public var lockInformation: Docusign.Esignature.EnvelopeLocks?
        @Named("messageLock")
        public var messageLock: String?
        public var name: String?
        @Named("newPassword")
        public var newPassword: String?
        public var notification: Docusign.Esignature.Notification?
        @Named("notificationUri")
        public var notificationUri: String?
        public var owner: Docusign.Esignature.UserInfo?
        @Named("pageCount")
        public var pageCount: String?
        public var password: String?
        @Named("passwordProtected")
        public var passwordProtected: String?
        @Named("powerForm")
        public var powerForm: Docusign.Esignature.PowerForm?
        @Named("powerForms")
        public var powerForms: [Docusign.Esignature.PowerForm]?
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
        public var shared: String?
        @Named("signerCanSignOnMobile")
        public var signerCanSignOnMobile: String?
        @Named("signingLocation")
        public var signingLocation: String?
        public var status: String?
        @Named("statusChangedDateTime")
        public var statusChangedDateTime: String?
        @Named("templateId")
        public var templateId: String?
        @Named("templatesUri")
        public var templatesUri: String?
        @Named("transactionId")
        public var transactionId: String?
        public var uri: String?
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
            autoMatch: String? = nil,
            autoMatchSpecifiedByUser: String? = nil,
            autoNavigation: String? = nil,
            brandId: String? = nil,
            brandLock: String? = nil,
            burnDefaultTabData: String? = nil,
            certificateUri: String? = nil,
            completedDateTime: String? = nil,
            copyRecipientData: String? = nil,
            created: String? = nil,
            createdDateTime: String? = nil,
            customFields: Docusign.Esignature.AccountCustomFields? = nil,
            customFieldsUri: String? = nil,
            declinedDateTime: String? = nil,
            deletedDateTime: String? = nil,
            deliveredDateTime: String? = nil,
            description: String? = nil,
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
            expireAfter: String? = nil,
            expireDateTime: String? = nil,
            expireEnabled: String? = nil,
            externalEnvelopeId: String? = nil,
            favoritedByMe: String? = nil,
            folderId: String? = nil,
            folderIds: [String]? = nil,
            folderName: String? = nil,
            folders: [Docusign.Esignature.Folder]? = nil,
            hasComments: String? = nil,
            hasFormDataChanged: String? = nil,
            hasWavFile: String? = nil,
            holder: String? = nil,
            initialSentDateTime: String? = nil,
            is21CfrPart11: String? = nil,
            isAceGenTemplate: String? = nil,
            isDocGenTemplate: String? = nil,
            isDynamicEnvelope: String? = nil,
            isSignatureProviderEnvelope: String? = nil,
            isTicketRelatedEnvelope: String? = nil,
            lastModified: String? = nil,
            lastModifiedBy: Docusign.Esignature.UserInfo? = nil,
            lastModifiedDateTime: String? = nil,
            lastUsed: String? = nil,
            location: String? = nil,
            lockInformation: Docusign.Esignature.EnvelopeLocks? = nil,
            messageLock: String? = nil,
            name: String? = nil,
            newPassword: String? = nil,
            notification: Docusign.Esignature.Notification? = nil,
            notificationUri: String? = nil,
            owner: Docusign.Esignature.UserInfo? = nil,
            pageCount: String? = nil,
            password: String? = nil,
            passwordProtected: String? = nil,
            powerForm: Docusign.Esignature.PowerForm? = nil,
            powerForms: [Docusign.Esignature.PowerForm]? = nil,
            purgeCompletedDate: String? = nil,
            purgeRequestDate: String? = nil,
            purgeState: String? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            recipientsLock: String? = nil,
            recipientsUri: String? = nil,
            sender: Docusign.Esignature.UserInfo? = nil,
            sentDateTime: String? = nil,
            shared: String? = nil,
            signerCanSignOnMobile: String? = nil,
            signingLocation: String? = nil,
            status: String? = nil,
            statusChangedDateTime: String? = nil,
            templateId: String? = nil,
            templatesUri: String? = nil,
            transactionId: String? = nil,
            uri: String? = nil,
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
            self.autoMatch = autoMatch
            self.autoMatchSpecifiedByUser = autoMatchSpecifiedByUser
            self.autoNavigation = autoNavigation
            self.brandId = brandId
            self.brandLock = brandLock
            self.burnDefaultTabData = burnDefaultTabData
            self.certificateUri = certificateUri
            self.completedDateTime = completedDateTime
            self.copyRecipientData = copyRecipientData
            self.created = created
            self.createdDateTime = createdDateTime
            self.customFields = customFields
            self.customFieldsUri = customFieldsUri
            self.declinedDateTime = declinedDateTime
            self.deletedDateTime = deletedDateTime
            self.deliveredDateTime = deliveredDateTime
            self.description = description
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
            self.expireAfter = expireAfter
            self.expireDateTime = expireDateTime
            self.expireEnabled = expireEnabled
            self.externalEnvelopeId = externalEnvelopeId
            self.favoritedByMe = favoritedByMe
            self.folderId = folderId
            self.folderIds = folderIds
            self.folderName = folderName
            self.folders = folders
            self.hasComments = hasComments
            self.hasFormDataChanged = hasFormDataChanged
            self.hasWavFile = hasWavFile
            self.holder = holder
            self.initialSentDateTime = initialSentDateTime
            self.is21CfrPart11 = is21CfrPart11
            self.isAceGenTemplate = isAceGenTemplate
            self.isDocGenTemplate = isDocGenTemplate
            self.isDynamicEnvelope = isDynamicEnvelope
            self.isSignatureProviderEnvelope = isSignatureProviderEnvelope
            self.isTicketRelatedEnvelope = isTicketRelatedEnvelope
            self.lastModified = lastModified
            self.lastModifiedBy = lastModifiedBy
            self.lastModifiedDateTime = lastModifiedDateTime
            self.lastUsed = lastUsed
            self.location = location
            self.lockInformation = lockInformation
            self.messageLock = messageLock
            self.name = name
            self.newPassword = newPassword
            self.notification = notification
            self.notificationUri = notificationUri
            self.owner = owner
            self.pageCount = pageCount
            self.password = password
            self.passwordProtected = passwordProtected
            self.powerForm = powerForm
            self.powerForms = powerForms
            self.purgeCompletedDate = purgeCompletedDate
            self.purgeRequestDate = purgeRequestDate
            self.purgeState = purgeState
            self.recipients = recipients
            self.recipientsLock = recipientsLock
            self.recipientsUri = recipientsUri
            self.sender = sender
            self.sentDateTime = sentDateTime
            self.shared = shared
            self.signerCanSignOnMobile = signerCanSignOnMobile
            self.signingLocation = signingLocation
            self.status = status
            self.statusChangedDateTime = statusChangedDateTime
            self.templateId = templateId
            self.templatesUri = templatesUri
            self.transactionId = transactionId
            self.uri = uri
            self.useDisclosure = useDisclosure
            self.uSigState = uSigState
            self.voidedDateTime = voidedDateTime
            self.voidedReason = voidedReason
            self.workflow = workflow
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var templates: [Docusign.Esignature.TemplateAutoMatch]?

        public init(templates: [Docusign.Esignature.TemplateAutoMatch]? = nil) {
            self.templates = templates
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: String?

        public init(include: String? = nil) {
            self.include = include
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdTemplateIdRequest: Hashable, Sendable, JSON.Coded {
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
        @Named("autoMatch")
        public var autoMatch: String?
        @Named("autoMatchSpecifiedByUser")
        public var autoMatchSpecifiedByUser: String?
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
        public var created: String?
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
        public var description: String?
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
        @Named("expireAfter")
        public var expireAfter: String?
        @Named("expireDateTime")
        public var expireDateTime: String?
        @Named("expireEnabled")
        public var expireEnabled: String?
        @Named("externalEnvelopeId")
        public var externalEnvelopeId: String?
        @Named("favoritedByMe")
        public var favoritedByMe: String?
        @Named("folderId")
        public var folderId: String?
        @Named("folderIds")
        public var folderIds: [String]?
        @Named("folderName")
        public var folderName: String?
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
        @Named("isAceGenTemplate")
        public var isAceGenTemplate: String?
        @Named("isDocGenTemplate")
        public var isDocGenTemplate: String?
        @Named("isDynamicEnvelope")
        public var isDynamicEnvelope: String?
        @Named("isSignatureProviderEnvelope")
        public var isSignatureProviderEnvelope: String?
        @Named("isTicketRelatedEnvelope")
        public var isTicketRelatedEnvelope: String?
        @Named("lastModified")
        public var lastModified: String?
        @Named("lastModifiedBy")
        public var lastModifiedBy: Docusign.Esignature.UserInfo?
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: String?
        @Named("lastUsed")
        public var lastUsed: String?
        public var location: String?
        @Named("lockInformation")
        public var lockInformation: Docusign.Esignature.EnvelopeLocks?
        @Named("messageLock")
        public var messageLock: String?
        public var name: String?
        @Named("newPassword")
        public var newPassword: String?
        public var notification: Docusign.Esignature.Notification?
        @Named("notificationUri")
        public var notificationUri: String?
        public var owner: Docusign.Esignature.UserInfo?
        @Named("pageCount")
        public var pageCount: String?
        public var password: String?
        @Named("passwordProtected")
        public var passwordProtected: String?
        @Named("powerForm")
        public var powerForm: Docusign.Esignature.PowerForm?
        @Named("powerForms")
        public var powerForms: [Docusign.Esignature.PowerForm]?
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
        public var shared: String?
        @Named("signerCanSignOnMobile")
        public var signerCanSignOnMobile: String?
        @Named("signingLocation")
        public var signingLocation: String?
        public var status: String?
        @Named("statusChangedDateTime")
        public var statusChangedDateTime: String?
        @Named("templateId")
        public var templateId: String?
        @Named("templatesUri")
        public var templatesUri: String?
        @Named("transactionId")
        public var transactionId: String?
        public var uri: String?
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
            autoMatch: String? = nil,
            autoMatchSpecifiedByUser: String? = nil,
            autoNavigation: String? = nil,
            brandId: String? = nil,
            brandLock: String? = nil,
            burnDefaultTabData: String? = nil,
            certificateUri: String? = nil,
            completedDateTime: String? = nil,
            copyRecipientData: String? = nil,
            created: String? = nil,
            createdDateTime: String? = nil,
            customFields: Docusign.Esignature.AccountCustomFields? = nil,
            customFieldsUri: String? = nil,
            declinedDateTime: String? = nil,
            deletedDateTime: String? = nil,
            deliveredDateTime: String? = nil,
            description: String? = nil,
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
            expireAfter: String? = nil,
            expireDateTime: String? = nil,
            expireEnabled: String? = nil,
            externalEnvelopeId: String? = nil,
            favoritedByMe: String? = nil,
            folderId: String? = nil,
            folderIds: [String]? = nil,
            folderName: String? = nil,
            folders: [Docusign.Esignature.Folder]? = nil,
            hasComments: String? = nil,
            hasFormDataChanged: String? = nil,
            hasWavFile: String? = nil,
            holder: String? = nil,
            initialSentDateTime: String? = nil,
            is21CfrPart11: String? = nil,
            isAceGenTemplate: String? = nil,
            isDocGenTemplate: String? = nil,
            isDynamicEnvelope: String? = nil,
            isSignatureProviderEnvelope: String? = nil,
            isTicketRelatedEnvelope: String? = nil,
            lastModified: String? = nil,
            lastModifiedBy: Docusign.Esignature.UserInfo? = nil,
            lastModifiedDateTime: String? = nil,
            lastUsed: String? = nil,
            location: String? = nil,
            lockInformation: Docusign.Esignature.EnvelopeLocks? = nil,
            messageLock: String? = nil,
            name: String? = nil,
            newPassword: String? = nil,
            notification: Docusign.Esignature.Notification? = nil,
            notificationUri: String? = nil,
            owner: Docusign.Esignature.UserInfo? = nil,
            pageCount: String? = nil,
            password: String? = nil,
            passwordProtected: String? = nil,
            powerForm: Docusign.Esignature.PowerForm? = nil,
            powerForms: [Docusign.Esignature.PowerForm]? = nil,
            purgeCompletedDate: String? = nil,
            purgeRequestDate: String? = nil,
            purgeState: String? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            recipientsLock: String? = nil,
            recipientsUri: String? = nil,
            sender: Docusign.Esignature.UserInfo? = nil,
            sentDateTime: String? = nil,
            shared: String? = nil,
            signerCanSignOnMobile: String? = nil,
            signingLocation: String? = nil,
            status: String? = nil,
            statusChangedDateTime: String? = nil,
            templateId: String? = nil,
            templatesUri: String? = nil,
            transactionId: String? = nil,
            uri: String? = nil,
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
            self.autoMatch = autoMatch
            self.autoMatchSpecifiedByUser = autoMatchSpecifiedByUser
            self.autoNavigation = autoNavigation
            self.brandId = brandId
            self.brandLock = brandLock
            self.burnDefaultTabData = burnDefaultTabData
            self.certificateUri = certificateUri
            self.completedDateTime = completedDateTime
            self.copyRecipientData = copyRecipientData
            self.created = created
            self.createdDateTime = createdDateTime
            self.customFields = customFields
            self.customFieldsUri = customFieldsUri
            self.declinedDateTime = declinedDateTime
            self.deletedDateTime = deletedDateTime
            self.deliveredDateTime = deliveredDateTime
            self.description = description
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
            self.expireAfter = expireAfter
            self.expireDateTime = expireDateTime
            self.expireEnabled = expireEnabled
            self.externalEnvelopeId = externalEnvelopeId
            self.favoritedByMe = favoritedByMe
            self.folderId = folderId
            self.folderIds = folderIds
            self.folderName = folderName
            self.folders = folders
            self.hasComments = hasComments
            self.hasFormDataChanged = hasFormDataChanged
            self.hasWavFile = hasWavFile
            self.holder = holder
            self.initialSentDateTime = initialSentDateTime
            self.is21CfrPart11 = is21CfrPart11
            self.isAceGenTemplate = isAceGenTemplate
            self.isDocGenTemplate = isDocGenTemplate
            self.isDynamicEnvelope = isDynamicEnvelope
            self.isSignatureProviderEnvelope = isSignatureProviderEnvelope
            self.isTicketRelatedEnvelope = isTicketRelatedEnvelope
            self.lastModified = lastModified
            self.lastModifiedBy = lastModifiedBy
            self.lastModifiedDateTime = lastModifiedDateTime
            self.lastUsed = lastUsed
            self.location = location
            self.lockInformation = lockInformation
            self.messageLock = messageLock
            self.name = name
            self.newPassword = newPassword
            self.notification = notification
            self.notificationUri = notificationUri
            self.owner = owner
            self.pageCount = pageCount
            self.password = password
            self.passwordProtected = passwordProtected
            self.powerForm = powerForm
            self.powerForms = powerForms
            self.purgeCompletedDate = purgeCompletedDate
            self.purgeRequestDate = purgeRequestDate
            self.purgeState = purgeState
            self.recipients = recipients
            self.recipientsLock = recipientsLock
            self.recipientsUri = recipientsUri
            self.sender = sender
            self.sentDateTime = sentDateTime
            self.shared = shared
            self.signerCanSignOnMobile = signerCanSignOnMobile
            self.signingLocation = signingLocation
            self.status = status
            self.statusChangedDateTime = statusChangedDateTime
            self.templateId = templateId
            self.templatesUri = templatesUri
            self.transactionId = transactionId
            self.uri = uri
            self.useDisclosure = useDisclosure
            self.uSigState = uSigState
            self.voidedDateTime = voidedDateTime
            self.voidedReason = voidedReason
            self.workflow = workflow
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdTemplateIdTemplatePart: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        public var groups: [Docusign.Esignature.Group]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            groups: [Docusign.Esignature.Group]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.groups = groups
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        public var groups: [Docusign.Esignature.Group]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            endPosition: String? = nil,
            groups: [Docusign.Esignature.Group]? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.endPosition = endPosition
            self.groups = groups
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Request {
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
