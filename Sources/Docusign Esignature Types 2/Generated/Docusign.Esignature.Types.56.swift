import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConditionalRecipientRule: Hashable, Sendable, JSON.Coded {
        public var conditions: [Docusign.Esignature.ConditionalRecipientRuleCondition]?
        public var order: String?
        @Named("recipientGroup")
        public var recipientGroup: Docusign.Esignature.RecipientGroup?
        @Named("recipientId")
        public var recipientId: String?

        public init(
            conditions: [Docusign.Esignature.ConditionalRecipientRuleCondition]? = nil,
            order: String? = nil,
            recipientGroup: Docusign.Esignature.RecipientGroup? = nil,
            recipientId: String? = nil
        ) {
            self.conditions = conditions
            self.order = order
            self.recipientGroup = recipientGroup
            self.recipientId = recipientId
        }
    }
}
