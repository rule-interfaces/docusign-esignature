import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeDocument: Hashable, Sendable, JSON.Coded {
        @Named("addedRecipientIds")
        public var addedRecipientIds: [String]?
        @Named("agreementType")
        public var agreementType: String?
        @Named("agreementTypeSource")
        public var agreementTypeSource: String?
        @Named("attachmentTabId")
        public var attachmentTabId: String?
        @Named("authoritativeCopy")
        public var authoritativeCopy: String?
        @Named("authoritativeCopyMetadata")
        public var authoritativeCopyMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("availableDocumentTypes")
        public var availableDocumentTypes: [Docusign.Esignature.SignatureType]?
        @Named("containsPdfFormFields")
        public var containsPdfFormFields: String?
        public var display: String?
        @Named("displayMetadata")
        public var displayMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("docGenDocumentStatus")
        public var docGenDocumentStatus: String?
        @Named("docGenErrors")
        public var docGenErrors: [Docusign.Esignature.DocGenSyntaxError]?
        @Named("docGenFormFields")
        public var docGenFormFields: [Docusign.Esignature.DocGenFormField]?
        @Named("documentBase64")
        public var documentBase64: String?
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?
        @Named("documentId")
        public var documentId: String?
        @Named("documentIdGuid")
        public var documentIdGuid: String?
        @Named("documentTemplateId")
        public var documentTemplateId: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("hasDigitalSignature")
        public var hasDigitalSignature: String?
        @Named("includeInDownload")
        public var includeInDownload: String?
        @Named("includeInDownloadMetadata")
        public var includeInDownloadMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("isAceGenDocument")
        public var isAceGenDocument: String?
        @Named("isDocGenDocument")
        public var isDocGenDocument: String?
        @Named("isEdited")
        public var isEdited: String?
        @Named("isExternallyAvailable")
        public var isExternallyAvailable: String?
        @Named("isFlattened")
        public var isFlattened: String?
        public var name: String?
        @Named("nameMetadata")
        public var nameMetadata: Docusign.Esignature.PropertyMetadata?
        public var order: String?
        public var pages: [Docusign.Esignature.Page]?
        @Named("signerMustAcknowledge")
        public var signerMustAcknowledge: String?
        @Named("signerMustAcknowledgeMetadata")
        public var signerMustAcknowledgeMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("sizeBytes")
        public var sizeBytes: String?
        @Named("templateLocked")
        public var templateLocked: String?
        @Named("templateRequired")
        public var templateRequired: String?
        public var type: String?
        public var uri: String?

        @inline(never)
        public init(
            addedRecipientIds: [String]? = nil,
            agreementType: String? = nil,
            agreementTypeSource: String? = nil,
            attachmentTabId: String? = nil,
            authoritativeCopy: String? = nil,
            authoritativeCopyMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            availableDocumentTypes: [Docusign.Esignature.SignatureType]? = nil,
            containsPdfFormFields: String? = nil,
            display: String? = nil,
            displayMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            docGenDocumentStatus: String? = nil,
            docGenErrors: [Docusign.Esignature.DocGenSyntaxError]? = nil,
            docGenFormFields: [Docusign.Esignature.DocGenFormField]? = nil,
            documentBase64: String? = nil,
            documentFields: [Docusign.Esignature.NameValue]? = nil,
            documentId: String? = nil,
            documentIdGuid: String? = nil,
            documentTemplateId: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            hasDigitalSignature: String? = nil,
            includeInDownload: String? = nil,
            includeInDownloadMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            isAceGenDocument: String? = nil,
            isDocGenDocument: String? = nil,
            isEdited: String? = nil,
            isExternallyAvailable: String? = nil,
            isFlattened: String? = nil,
            name: String? = nil,
            nameMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            order: String? = nil,
            pages: [Docusign.Esignature.Page]? = nil,
            signerMustAcknowledge: String? = nil,
            signerMustAcknowledgeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            sizeBytes: String? = nil,
            templateLocked: String? = nil,
            templateRequired: String? = nil,
            type: String? = nil,
            uri: String? = nil
        ) {
            self.addedRecipientIds = addedRecipientIds
            self.agreementType = agreementType
            self.agreementTypeSource = agreementTypeSource
            self.attachmentTabId = attachmentTabId
            self.authoritativeCopy = authoritativeCopy
            self.authoritativeCopyMetadata = authoritativeCopyMetadata
            self.availableDocumentTypes = availableDocumentTypes
            self.containsPdfFormFields = containsPdfFormFields
            self.display = display
            self.displayMetadata = displayMetadata
            self.docGenDocumentStatus = docGenDocumentStatus
            self.docGenErrors = docGenErrors
            self.docGenFormFields = docGenFormFields
            self.documentBase64 = documentBase64
            self.documentFields = documentFields
            self.documentId = documentId
            self.documentIdGuid = documentIdGuid
            self.documentTemplateId = documentTemplateId
            self.errorDetails = errorDetails
            self.hasDigitalSignature = hasDigitalSignature
            self.includeInDownload = includeInDownload
            self.includeInDownloadMetadata = includeInDownloadMetadata
            self.isAceGenDocument = isAceGenDocument
            self.isDocGenDocument = isDocGenDocument
            self.isEdited = isEdited
            self.isExternallyAvailable = isExternallyAvailable
            self.isFlattened = isFlattened
            self.name = name
            self.nameMetadata = nameMetadata
            self.order = order
            self.pages = pages
            self.signerMustAcknowledge = signerMustAcknowledge
            self.signerMustAcknowledgeMetadata = signerMustAcknowledgeMetadata
            self.sizeBytes = sizeBytes
            self.templateLocked = templateLocked
            self.templateRequired = templateRequired
            self.type = type
            self.uri = uri
        }
    }
}
