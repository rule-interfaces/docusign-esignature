import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrefillFormData: Hashable, Sendable, JSON.Coded {
        @Named("formData")
        public var formData: [Docusign.Esignature.FormDataItem]?
        @Named("senderEmail")
        public var senderEmail: String?
        @Named("senderName")
        public var senderName: String?
        @Named("senderUserId")
        public var senderUserId: String?

        public init(formData: [Docusign.Esignature.FormDataItem]? = nil, senderEmail: String? = nil, senderName: String? = nil, senderUserId: String? = nil) {
            self.formData = formData
            self.senderEmail = senderEmail
            self.senderName = senderName
            self.senderUserId = senderUserId
        }
    }
}
