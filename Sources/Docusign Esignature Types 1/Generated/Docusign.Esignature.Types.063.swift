import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ViewUrl: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdEvidenceResourceToken: Hashable, Sendable, JSON.Coded {
        @Named("proofBaseURI")
        public var proofBaseUri: String?
        @Named("resourceToken")
        public var resourceToken: String?

        public init(proofBaseUri: String? = nil, resourceToken: String? = nil) {
            self.proofBaseUri = proofBaseUri
            self.resourceToken = resourceToken
        }
    }
}
