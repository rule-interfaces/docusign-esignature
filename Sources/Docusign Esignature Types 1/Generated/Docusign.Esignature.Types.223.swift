import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalDocServiceErrorDetails: Hashable, Sendable, JSON.Coded {
        @Named("authenticationUrl")
        public var authenticationUrl: String?
        @Named("errorCode")
        public var errorCode: String?
        public var message: String?

        public init(authenticationUrl: String? = nil, errorCode: String? = nil, message: String? = nil) {
            self.authenticationUrl = authenticationUrl
            self.errorCode = errorCode
            self.message = message
        }
    }
}
