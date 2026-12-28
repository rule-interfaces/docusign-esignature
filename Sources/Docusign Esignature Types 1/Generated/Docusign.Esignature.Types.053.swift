import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeMetadata: Hashable, Sendable, JSON.Coded {
        @Named("allowAdvancedCorrect")
        public var allowAdvancedCorrect: String?
        @Named("allowCorrect")
        public var allowCorrect: String?
        @Named("enableSignWithNotary")
        public var enableSignWithNotary: String?

        public init(allowAdvancedCorrect: String? = nil, allowCorrect: String? = nil, enableSignWithNotary: String? = nil) {
            self.allowAdvancedCorrect = allowAdvancedCorrect
            self.allowCorrect = allowCorrect
            self.enableSignWithNotary = enableSignWithNotary
        }
    }
}
