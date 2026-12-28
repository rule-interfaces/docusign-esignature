public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenFormat: Hashable, Sendable, JSON.Coded {
        public var expression: String?
        public var locale: String?

        public init(expression: String? = nil, locale: String? = nil) {
            self.expression = expression
            self.locale = locale
        }
    }
}
