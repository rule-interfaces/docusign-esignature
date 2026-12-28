import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientRules: Hashable, Sendable, JSON.Coded {
        @Named("conditionalRecipients")
        public var conditionalRecipients: [Docusign.Esignature.ConditionalRecipientRule]?

        public init(conditionalRecipients: [Docusign.Esignature.ConditionalRecipientRule]? = nil) {
            self.conditionalRecipients = conditionalRecipients
        }
    }
}
