import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPasswordLockoutDurationMinutes: Hashable, Sendable, JSON.Coded {
        @Named("maximumMinutes")
        public var maximumMinutes: String?
        @Named("minimumMinutes")
        public var minimumMinutes: String?

        public init(maximumMinutes: String? = nil, minimumMinutes: String? = nil) {
            self.maximumMinutes = maximumMinutes
            self.minimumMinutes = minimumMinutes
        }
    }
}
