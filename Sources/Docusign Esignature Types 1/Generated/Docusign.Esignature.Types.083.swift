import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountPasswordMinimumPasswordAgeDays: Hashable, Sendable, JSON.Coded {
        @Named("maximumAge")
        public var maximumAge: String?
        @Named("minimumAge")
        public var minimumAge: String?

        public init(maximumAge: String? = nil, minimumAge: String? = nil) {
            self.maximumAge = maximumAge
            self.minimumAge = minimumAge
        }
    }
}
