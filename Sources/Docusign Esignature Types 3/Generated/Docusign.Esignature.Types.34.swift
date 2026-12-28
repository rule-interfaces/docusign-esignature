import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientFormData: Hashable, Sendable, JSON.Coded {
        @Named("DeclinedTime")
        public var declinedTime: String?
        @Named("DeliveredTime")
        public var deliveredTime: String?
        public var email: String?
        @Named("formData")
        public var formData: [Docusign.Esignature.FormDataItem]?
        public var name: String?
        @Named("recipientId")
        public var recipientId: String?
        @Named("SentTime")
        public var sentTime: String?
        @Named("SignedTime")
        public var signedTime: String?

        public init(
            declinedTime: String? = nil,
            deliveredTime: String? = nil,
            email: String? = nil,
            formData: [Docusign.Esignature.FormDataItem]? = nil,
            name: String? = nil,
            recipientId: String? = nil,
            sentTime: String? = nil,
            signedTime: String? = nil
        ) {
            self.declinedTime = declinedTime
            self.deliveredTime = deliveredTime
            self.email = email
            self.formData = formData
            self.name = name
            self.recipientId = recipientId
            self.sentTime = sentTime
            self.signedTime = signedTime
        }
    }
}
