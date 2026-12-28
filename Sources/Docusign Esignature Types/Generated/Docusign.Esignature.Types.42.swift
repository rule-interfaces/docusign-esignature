public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientRouting: Hashable, Sendable, JSON.Coded {
        public var rules: Docusign.Esignature.RecipientRules?

        public init(rules: Docusign.Esignature.RecipientRules? = nil) {
            self.rules = rules
        }
    }
}
