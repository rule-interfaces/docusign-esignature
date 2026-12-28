import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentGatewayAccountSetting: Hashable, Sendable, JSON.Coded {
        @Named("apiFields")
        public var apiFields: String?
        @Named("authorizationCode")
        public var authorizationCode: String?
        @Named("credentialStatus")
        public var credentialStatus: String?
        @Named("merchantId")
        public var merchantId: String?

        public init(apiFields: String? = nil, authorizationCode: String? = nil, credentialStatus: String? = nil, merchantId: String? = nil) {
            self.apiFields = apiFields
            self.authorizationCode = authorizationCode
            self.credentialStatus = credentialStatus
            self.merchantId = merchantId
        }
    }
}
