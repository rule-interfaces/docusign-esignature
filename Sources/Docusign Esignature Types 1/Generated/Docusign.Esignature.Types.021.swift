import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandLogos: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var primary: String?
        public var secondary: String?

        public init(email: String? = nil, primary: String? = nil, secondary: String? = nil) {
            self.email = email
            self.primary = primary
            self.secondary = secondary
        }
    }
}

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandResourceUrls: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var sending: String?
        public var signing: String?
        @Named("signingCaptive")
        public var signingCaptive: String?

        public init(email: String? = nil, sending: String? = nil, signing: String? = nil, signingCaptive: String? = nil) {
            self.email = email
            self.sending = sending
            self.signing = signing
            self.signingCaptive = signingCaptive
        }
    }
}
