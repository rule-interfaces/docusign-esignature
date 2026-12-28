public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPasswordStrengthType: Hashable, Sendable, JSON.Coded {
        public var options: [Docusign.Esignature.AccountPasswordStrengthTypeOption]?

        public init(options: [Docusign.Esignature.AccountPasswordStrengthTypeOption]? = nil) {
            self.options = options
        }
    }
}
