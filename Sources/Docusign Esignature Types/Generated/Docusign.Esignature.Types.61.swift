import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountSharedAccess: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("endPosition")
        public var endPosition: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: String?
        @Named("sharedAccess")
        public var sharedAccess: [Docusign.Esignature.MemberSharedItems]?
        @Named("startPosition")
        public var startPosition: String?
        @Named("totalSetSize")
        public var totalSetSize: String?

        public init(
            accountId: String? = nil,
            endPosition: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            nextUri: String? = nil,
            previousUri: String? = nil,
            resultSetSize: String? = nil,
            sharedAccess: [Docusign.Esignature.MemberSharedItems]? = nil,
            startPosition: String? = nil,
            totalSetSize: String? = nil
        ) {
            self.accountId = accountId
            self.endPosition = endPosition
            self.errorDetails = errorDetails
            self.nextUri = nextUri
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.sharedAccess = sharedAccess
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
