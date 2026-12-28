import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectUserObject: Hashable, Sendable, JSON.Coded {
        public var configurationtype: String?
        @Named("connectId")
        public var connectId: String?
        public var enabled: String?
        @Named("hasAccess")
        public var hasAccess: String?
        @Named("senderSearchableItems")
        public var senderSearchableItems: [String]?

        public init(configurationtype: String? = nil, connectId: String? = nil, enabled: String? = nil, hasAccess: String? = nil, senderSearchableItems: [String]? = nil) {
            self.configurationtype = configurationtype
            self.connectId = connectId
            self.enabled = enabled
            self.hasAccess = hasAccess
            self.senderSearchableItems = senderSearchableItems
        }
    }
}
