import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandEmailContent: Hashable, Sendable, JSON.Coded {
        public var content: String?
        @Named("emailContentType")
        public var emailContentType: String?
        @Named("emailToLink")
        public var emailToLink: String?
        @Named("linkText")
        public var linkText: String?

        public init(content: String? = nil, emailContentType: String? = nil, emailToLink: String? = nil, linkText: String? = nil) {
            self.content = content
            self.emailContentType = emailContentType
            self.emailToLink = emailToLink
            self.linkText = linkText
        }
    }
}
