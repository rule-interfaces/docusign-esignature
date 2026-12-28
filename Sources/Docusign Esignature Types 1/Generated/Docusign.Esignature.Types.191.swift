import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientProofFile: Hashable, Sendable, JSON.Coded {
        @Named("hasIdentityAttempts")
        public var hasIdentityAttempts: String?
        @Named("isInProofFile")
        public var isInProofFile: String?

        public init(hasIdentityAttempts: String? = nil, isInProofFile: String? = nil) {
            self.hasIdentityAttempts = hasIdentityAttempts
            self.isInProofFile = isInProofFile
        }
    }
}
