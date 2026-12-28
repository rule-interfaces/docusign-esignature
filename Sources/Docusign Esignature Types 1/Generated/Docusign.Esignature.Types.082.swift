public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPasswordLockoutDurationType: Hashable, Sendable, JSON.Coded {
        public var options: [String]?

        public init(options: [String]? = nil) {
            self.options = options
        }
    }
}
