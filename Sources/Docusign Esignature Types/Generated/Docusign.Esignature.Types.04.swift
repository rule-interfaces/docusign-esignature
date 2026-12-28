import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendingCopy: Hashable, Sendable, JSON.Coded {
        @Named("customFields")
        public var customFields: [Docusign.Esignature.BulkSendingCopyCustomField]?
        @Named("docGenFormFields")
        public var docGenFormFields: [Docusign.Esignature.BulksendingCopyDocGenFormField]?
        @Named("emailBlurb")
        public var emailBlurb: String?
        @Named("emailSubject")
        public var emailSubject: String?
        @Named("prefillTabs")
        public var prefillTabs: [Docusign.Esignature.BulkSendingCopyPrefillTab]?
        public var recipients: [Docusign.Esignature.BulkSendingCopyRecipient]?

        public init(
            customFields: [Docusign.Esignature.BulkSendingCopyCustomField]? = nil,
            docGenFormFields: [Docusign.Esignature.BulksendingCopyDocGenFormField]? = nil,
            emailBlurb: String? = nil,
            emailSubject: String? = nil,
            prefillTabs: [Docusign.Esignature.BulkSendingCopyPrefillTab]? = nil,
            recipients: [Docusign.Esignature.BulkSendingCopyRecipient]? = nil
        ) {
            self.customFields = customFields
            self.docGenFormFields = docGenFormFields
            self.emailBlurb = emailBlurb
            self.emailSubject = emailSubject
            self.prefillTabs = prefillTabs
            self.recipients = recipients
        }
    }
}
