import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalRecipientRuleFilter: Hashable, Sendable, JSON.Coded {
        public var `operator`: String?
        @Named("recipientId")
        public var recipientId: String?
        public var scope: String?
        @Named("tabId")
        public var tabId: String?
        @Named("tabLabel")
        public var tabLabel: String?
        @Named("tabType")
        public var tabType: String?
        public var value: String?

        public init(operator: String? = nil, recipientId: String? = nil, scope: String? = nil, tabId: String? = nil, tabLabel: String? = nil, tabType: String? = nil, value: String? = nil) {
            self.`operator` = `operator`
            self.recipientId = recipientId
            self.scope = scope
            self.tabId = tabId
            self.tabLabel = tabLabel
            self.tabType = tabType
            self.value = value
        }
    }
}
