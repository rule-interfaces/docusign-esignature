import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceSettings: Hashable, Sendable, JSON.Coded {
        @Named("commentsAllowed")
        public var commentsAllowed: String?

        public init(commentsAllowed: String? = nil) {
            self.commentsAllowed = commentsAllowed
        }
    }
}
