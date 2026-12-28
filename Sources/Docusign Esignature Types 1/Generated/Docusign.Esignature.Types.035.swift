import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectOAuthConfig: Hashable, Sendable, JSON.Coded {
        @Named("authorizationServerUrl")
        public var authorizationServerUrl: String?
        @Named("clientId")
        public var clientId: String?
        @Named("clientSecret")
        public var clientSecret: String?
        @Named("customParameters")
        public var customParameters: [String: String]?
        public var scope: String?

        public init(authorizationServerUrl: String? = nil, clientId: String? = nil, clientSecret: String? = nil, customParameters: [String: String]? = nil, scope: String? = nil) {
            self.authorizationServerUrl = authorizationServerUrl
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.customParameters = customParameters
            self.scope = scope
        }
    }
}
