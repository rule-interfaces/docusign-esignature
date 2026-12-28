import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthorizationWithStatus: Hashable, Sendable, JSON.Coded {
        public var authorization: Docusign.Esignature.UserAuthorization?
        @Named("errorMessage")
        public var errorMessage: String?
        public var success: String?

        public init(authorization: Docusign.Esignature.UserAuthorization? = nil, errorMessage: String? = nil, success: String? = nil) {
            self.authorization = authorization
            self.errorMessage = errorMessage
            self.success = success
        }
    }
}
