import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizationIdWithStatus: Hashable, Sendable, JSON.Coded {
        @Named("authorizationId")
        public var authorizationId: String?
        @Named("errorMessage")
        public var errorMessage: String?
        public var success: String?

        public init(authorizationId: String? = nil, errorMessage: String? = nil, success: String? = nil) {
            self.authorizationId = authorizationId
            self.errorMessage = errorMessage
            self.success = success
        }
    }
}
