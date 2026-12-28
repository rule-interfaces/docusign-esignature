import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        @Named("envelopeId")
        public var envelopeId: String?
        public var hmac: String?
        public var id: String?
        public var mentions: [String]?
        public var read: Bool?
        @Named("sentByEmail")
        public var sentByEmail: String?
        @Named("sentByFullName")
        public var sentByFullName: String?
        @Named("sentByImageId")
        public var sentByImageId: String?
        @Named("sentByInitials")
        public var sentByInitials: String?
        @Named("sentByRecipientId")
        public var sentByRecipientId: String?
        @Named("sentByUserId")
        public var sentByUserId: String?
        @Named("signingGroupId")
        public var signingGroupId: String?
        @Named("signingGroupName")
        public var signingGroupName: String?
        public var subject: String?
        @Named("tabId")
        public var tabId: String?
        public var text: String?
        @Named("threadId")
        public var threadId: String?
        @Named("threadOriginatorId")
        public var threadOriginatorId: String?
        public var timestamp: String?
        @Named("timeStampFormatted")
        public var timeStampFormatted: String?
        @Named("visibleTo")
        public var visibleTo: [String]?

        public init(
            envelopeId: String? = nil,
            hmac: String? = nil,
            id: String? = nil,
            mentions: [String]? = nil,
            read: Bool? = nil,
            sentByEmail: String? = nil,
            sentByFullName: String? = nil,
            sentByImageId: String? = nil,
            sentByInitials: String? = nil,
            sentByRecipientId: String? = nil,
            sentByUserId: String? = nil,
            signingGroupId: String? = nil,
            signingGroupName: String? = nil,
            subject: String? = nil,
            tabId: String? = nil,
            text: String? = nil,
            threadId: String? = nil,
            threadOriginatorId: String? = nil,
            timestamp: String? = nil,
            timeStampFormatted: String? = nil,
            visibleTo: [String]? = nil
        ) {
            self.envelopeId = envelopeId
            self.hmac = hmac
            self.id = id
            self.mentions = mentions
            self.read = read
            self.sentByEmail = sentByEmail
            self.sentByFullName = sentByFullName
            self.sentByImageId = sentByImageId
            self.sentByInitials = sentByInitials
            self.sentByRecipientId = sentByRecipientId
            self.sentByUserId = sentByUserId
            self.signingGroupId = signingGroupId
            self.signingGroupName = signingGroupName
            self.subject = subject
            self.tabId = tabId
            self.text = text
            self.threadId = threadId
            self.threadOriginatorId = threadOriginatorId
            self.timestamp = timestamp
            self.timeStampFormatted = timeStampFormatted
            self.visibleTo = visibleTo
        }
    }
}
