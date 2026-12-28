import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SocialAccountInformation: Hashable, Sendable, JSON.Coded {
        public var email: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var provider: String?
        @Named("socialId")
        public var socialId: String?
        @Named("userName")
        public var userName: String?

        public init(email: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, provider: String? = nil, socialId: String? = nil, userName: String? = nil) {
            self.email = email
            self.errorDetails = errorDetails
            self.provider = provider
            self.socialId = socialId
            self.userName = userName
        }
    }
}
