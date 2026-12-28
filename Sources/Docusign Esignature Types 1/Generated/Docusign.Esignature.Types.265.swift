import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalRecipientRuleCondition: Hashable, Sendable, JSON.Coded {
        public var filters: [Docusign.Esignature.ConditionalRecipientRuleFilter]?
        public var order: String?
        @Named("recipientLabel")
        public var recipientLabel: String?

        public init(filters: [Docusign.Esignature.ConditionalRecipientRuleFilter]? = nil, order: String? = nil, recipientLabel: String? = nil) {
            self.filters = filters
            self.order = order
            self.recipientLabel = recipientLabel
        }
    }
}
