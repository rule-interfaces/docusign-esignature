import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountMinimumPasswordLength: Hashable, Sendable, JSON.Coded {
        @Named("maximumLength")
        public var maximumLength: String?
        @Named("minimumLength")
        public var minimumLength: String?

        public init(maximumLength: String? = nil, minimumLength: String? = nil) {
            self.maximumLength = maximumLength
            self.minimumLength = minimumLength
        }
    }
}
