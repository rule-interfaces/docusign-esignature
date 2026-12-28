import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserSharedItem: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var shared: String?
        public var user: Docusign.Esignature.UserInfo?

        public init(errorDetails: Docusign.Esignature.ErrorDetails? = nil, shared: String? = nil, user: Docusign.Esignature.UserInfo? = nil) {
            self.errorDetails = errorDetails
            self.shared = shared
            self.user = user
        }
    }
}
