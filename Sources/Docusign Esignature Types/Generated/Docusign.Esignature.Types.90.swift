import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderItem: Hashable, Sendable, JSON.Coded {
        @Named("completedDateTime")
        public var completedDateTime: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        @Named("envelopeId")
        public var envelopeId: String?
        @Named("envelopeUri")
        public var envelopeUri: String?
        @Named("expireDateTime")
        public var expireDateTime: String?
        @Named("folderId")
        public var folderId: String?
        @Named("folderUri")
        public var folderUri: String?
        @Named("is21CFRPart11")
        public var is21CfrPart11: String?
        @Named("lastModifiedDateTime")
        public var lastModifiedDateTime: String?
        @Named("ownerName")
        public var ownerName: String?
        public var recipients: Docusign.Esignature.EnvelopeRecipients?
        @Named("recipientsUri")
        public var recipientsUri: String?
        @Named("senderCompany")
        public var senderCompany: String?
        @Named("senderEmail")
        public var senderEmail: String?
        @Named("senderName")
        public var senderName: String?
        @Named("senderUserId")
        public var senderUserId: String?
        @Named("sentDateTime")
        public var sentDateTime: String?
        public var status: String?
        public var subject: String?
        @Named("templateId")
        public var templateId: String?
        @Named("templateUri")
        public var templateUri: String?

        public init(
            completedDateTime: String? = nil,
            createdDateTime: String? = nil,
            envelopeId: String? = nil,
            envelopeUri: String? = nil,
            expireDateTime: String? = nil,
            folderId: String? = nil,
            folderUri: String? = nil,
            is21CfrPart11: String? = nil,
            lastModifiedDateTime: String? = nil,
            ownerName: String? = nil,
            recipients: Docusign.Esignature.EnvelopeRecipients? = nil,
            recipientsUri: String? = nil,
            senderCompany: String? = nil,
            senderEmail: String? = nil,
            senderName: String? = nil,
            senderUserId: String? = nil,
            sentDateTime: String? = nil,
            status: String? = nil,
            subject: String? = nil,
            templateId: String? = nil,
            templateUri: String? = nil
        ) {
            self.completedDateTime = completedDateTime
            self.createdDateTime = createdDateTime
            self.envelopeId = envelopeId
            self.envelopeUri = envelopeUri
            self.expireDateTime = expireDateTime
            self.folderId = folderId
            self.folderUri = folderUri
            self.is21CfrPart11 = is21CfrPart11
            self.lastModifiedDateTime = lastModifiedDateTime
            self.ownerName = ownerName
            self.recipients = recipients
            self.recipientsUri = recipientsUri
            self.senderCompany = senderCompany
            self.senderEmail = senderEmail
            self.senderName = senderName
            self.senderUserId = senderUserId
            self.sentDateTime = sentDateTime
            self.status = status
            self.subject = subject
            self.templateId = templateId
            self.templateUri = templateUri
        }
    }
}
