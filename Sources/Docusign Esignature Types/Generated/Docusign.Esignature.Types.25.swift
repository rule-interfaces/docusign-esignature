import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeFormData: Hashable, Sendable, JSON.Coded {
        @Named("emailSubject")
        public var emailSubject: String?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("formData")
        public var formData: [Docusign.Esignature.FormDataItem]?
        @Named("prefillFormData")
        public var prefillFormData: Docusign.Esignature.PrefillFormData?
        @Named("recipientFormData")
        public var recipientFormData: [Docusign.Esignature.RecipientFormData]?
        @Named("sentDateTime")
        public var sentDateTime: String?
        public var status: String?

        public init(
            emailSubject: String? = nil,
            envelopeId: String? = nil,
            formData: [Docusign.Esignature.FormDataItem]? = nil,
            prefillFormData: Docusign.Esignature.PrefillFormData? = nil,
            recipientFormData: [Docusign.Esignature.RecipientFormData]? = nil,
            sentDateTime: String? = nil,
            status: String? = nil
        ) {
            self.emailSubject = emailSubject
            self.envelopeId = envelopeId
            self.formData = formData
            self.prefillFormData = prefillFormData
            self.recipientFormData = recipientFormData
            self.sentDateTime = sentDateTime
            self.status = status
        }
    }
}
