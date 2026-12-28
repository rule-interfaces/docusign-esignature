import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerFormFormDataRecipient: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("formData")
        public var formData: [Docusign.Esignature.NameValue]?
        public var name: String?
        @Named("recipientId")
        public var recipientId: String?

        public init(email: String? = nil, formData: [Docusign.Esignature.NameValue]? = nil, name: String? = nil, recipientId: String? = nil) {
            self.email = email
            self.formData = formData
            self.name = name
            self.recipientId = recipientId
        }
    }
}
