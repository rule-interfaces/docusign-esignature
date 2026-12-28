import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegratedUserInfoList: Hashable, Sendable, JSON.Coded {
        @Named("allUsersSelected")
        public var allUsersSelected: String?
        @Named("endPosition")
        public var endPosition: String?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?
        public var users: [Docusign.Esignature.UserInfo]?

        public init(
            allUsersSelected: String? = nil,
            endPosition: String? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil,
            users: [Docusign.Esignature.UserInfo]? = nil
        ) {
            self.allUsersSelected = allUsersSelected
            self.endPosition = endPosition
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
            self.users = users
        }
    }
}
