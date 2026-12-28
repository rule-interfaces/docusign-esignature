import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceList: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?
        public var workspaces: [Docusign.Esignature.Workspace]?

        public init(endPosition: String? = nil, resultSetSize: String? = nil, startPosition: String? = nil, totalSetSize: String? = nil, workspaces: [Docusign.Esignature.Workspace]? = nil) {
            self.endPosition = endPosition
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
            self.workspaces = workspaces
        }
    }
}
