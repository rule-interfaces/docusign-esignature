import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Document: Hashable, Sendable, JSON.Coded {
        @Named("applyAnchorTabs")
        public var applyAnchorTabs: String?
        @Named("assignTabsToRecipientId")
        public var assignTabsToRecipientId: String?
        @Named("authoritativeCopy")
        public var authoritativeCopy: Bool?
        public var display: String?
        @Named("docGenDocumentStatus")
        public var docGenDocumentStatus: String?
        @Named("docGenFormFields")
        public var docGenFormFields: [Docusign.Esignature.DocGenFormField]?
        @Named("documentBase64")
        public var documentBase64: String?
        @Named("documentFields")
        public var documentFields: [Docusign.Esignature.NameValue]?
        @Named("documentId")
        public var documentId: String?
        @Named("documentTemplateId")
        public var documentTemplateId: String?
        @Named("encryptedWithKeyManager")
        public var encryptedWithKeyManager: String?
        @Named("fileExtension")
        public var fileExtension: String?
        @Named("fileFormatHint")
        public var fileFormatHint: String?
        @Named("htmlDefinition")
        public var htmlDefinition: Docusign.Esignature.DocumentHtmlDefinition?
        @Named("includeInDownload")
        public var includeInDownload: String?
        @Named("isDocGenDocument")
        public var isDocGenDocument: String?
        @Named("matchBoxes")
        public var matchBoxes: [Docusign.Esignature.MatchBox]?
        public var name: String?
        public var order: String?
        public var pages: String?
        public var password: String?
        @Named("pdfFormFieldOption")
        public var pdfFormFieldOption: String?
        @Named("remoteUrl")
        public var remoteUrl: String?
        @Named("signerMustAcknowledge")
        public var signerMustAcknowledge: String?
        @Named("signerMustAcknowledgeUseAccountDefault")
        public var signerMustAcknowledgeUseAccountDefault: Bool?
        public var tabs: Docusign.Esignature.EnvelopeRecipientTabs?
        @Named("templateLocked")
        public var templateLocked: String?
        @Named("templateRequired")
        public var templateRequired: String?
        @Named("transformPdfFields")
        public var transformPdfFields: String?
        public var uri: String?

        @inline(never)
        public init(
            applyAnchorTabs: String? = nil,
            assignTabsToRecipientId: String? = nil,
            authoritativeCopy: Bool? = nil,
            display: String? = nil,
            docGenDocumentStatus: String? = nil,
            docGenFormFields: [Docusign.Esignature.DocGenFormField]? = nil,
            documentBase64: String? = nil,
            documentFields: [Docusign.Esignature.NameValue]? = nil,
            documentId: String? = nil,
            documentTemplateId: String? = nil,
            encryptedWithKeyManager: String? = nil,
            fileExtension: String? = nil,
            fileFormatHint: String? = nil,
            htmlDefinition: Docusign.Esignature.DocumentHtmlDefinition? = nil,
            includeInDownload: String? = nil,
            isDocGenDocument: String? = nil,
            matchBoxes: [Docusign.Esignature.MatchBox]? = nil,
            name: String? = nil,
            order: String? = nil,
            pages: String? = nil,
            password: String? = nil,
            pdfFormFieldOption: String? = nil,
            remoteUrl: String? = nil,
            signerMustAcknowledge: String? = nil,
            signerMustAcknowledgeUseAccountDefault: Bool? = nil,
            tabs: Docusign.Esignature.EnvelopeRecipientTabs? = nil,
            templateLocked: String? = nil,
            templateRequired: String? = nil,
            transformPdfFields: String? = nil,
            uri: String? = nil
        ) {
            self.applyAnchorTabs = applyAnchorTabs
            self.assignTabsToRecipientId = assignTabsToRecipientId
            self.authoritativeCopy = authoritativeCopy
            self.display = display
            self.docGenDocumentStatus = docGenDocumentStatus
            self.docGenFormFields = docGenFormFields
            self.documentBase64 = documentBase64
            self.documentFields = documentFields
            self.documentId = documentId
            self.documentTemplateId = documentTemplateId
            self.encryptedWithKeyManager = encryptedWithKeyManager
            self.fileExtension = fileExtension
            self.fileFormatHint = fileFormatHint
            self.htmlDefinition = htmlDefinition
            self.includeInDownload = includeInDownload
            self.isDocGenDocument = isDocGenDocument
            self.matchBoxes = matchBoxes
            self.name = name
            self.order = order
            self.pages = pages
            self.password = password
            self.pdfFormFieldOption = pdfFormFieldOption
            self.remoteUrl = remoteUrl
            self.signerMustAcknowledge = signerMustAcknowledge
            self.signerMustAcknowledgeUseAccountDefault = signerMustAcknowledgeUseAccountDefault
            self.tabs = tabs
            self.templateLocked = templateLocked
            self.templateRequired = templateRequired
            self.transformPdfFields = transformPdfFields
            self.uri = uri
        }
    }
}
