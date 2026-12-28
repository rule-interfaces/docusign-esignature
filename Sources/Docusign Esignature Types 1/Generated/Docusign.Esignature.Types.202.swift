import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeViewRecipientSettings: Hashable, Sendable, JSON.Coded {
        @Named("showBulkSend")
        public var showBulkSend: String?
        @Named("showContactsList")
        public var showContactsList: String?
        @Named("showEditMessage")
        public var showEditMessage: String?
        @Named("showEditRecipients")
        public var showEditRecipients: String?

        public init(showBulkSend: String? = nil, showContactsList: String? = nil, showEditMessage: String? = nil, showEditRecipients: String? = nil) {
            self.showBulkSend = showBulkSend
            self.showContactsList = showContactsList
            self.showEditMessage = showEditMessage
            self.showEditRecipients = showEditRecipients
        }
    }
}
