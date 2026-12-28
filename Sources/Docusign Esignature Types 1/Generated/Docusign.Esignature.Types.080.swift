import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPasswordExpirePasswordDays: Hashable, Sendable, JSON.Coded {
        @Named("maximumDays")
        public var maximumDays: String?
        @Named("minimumDays")
        public var minimumDays: String?

        public init(maximumDays: String? = nil, minimumDays: String? = nil) {
            self.maximumDays = maximumDays
            self.minimumDays = minimumDays
        }
    }
}
