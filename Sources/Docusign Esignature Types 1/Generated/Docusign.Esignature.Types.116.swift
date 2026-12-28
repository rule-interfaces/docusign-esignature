import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudStorageProvider: Hashable, Sendable, JSON.Coded {
        @Named("authenticationUrl")
        public var authenticationUrl: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("redirectUrl")
        public var redirectUrl: String?
        public var service: String?
        @Named("serviceId")
        public var serviceId: String?

        public init(authenticationUrl: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, redirectUrl: String? = nil, service: String? = nil, serviceId: String? = nil) {
            self.authenticationUrl = authenticationUrl
            self.errorDetails = errorDetails
            self.redirectUrl = redirectUrl
            self.service = service
            self.serviceId = serviceId
        }
    }
}
