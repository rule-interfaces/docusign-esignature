import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningGroupUser: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("userName")
        public var userName: String?

        public init(email: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, userName: String? = nil) {
            self.email = email
            self.errorDetails = errorDetails
            self.userName = userName
        }
    }
}
