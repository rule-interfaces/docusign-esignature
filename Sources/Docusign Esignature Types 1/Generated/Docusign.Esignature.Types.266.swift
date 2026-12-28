import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientGroup: Hashable, Sendable, JSON.Coded {
        @Named("groupMessage")
        public var groupMessage: String?
        @Named("groupName")
        public var groupName: String?
        public var recipients: [Docusign.Esignature.RecipientOption]?

        public init(groupMessage: String? = nil, groupName: String? = nil, recipients: [Docusign.Esignature.RecipientOption]? = nil) {
            self.groupMessage = groupMessage
            self.groupName = groupName
            self.recipients = recipients
        }
    }
}
