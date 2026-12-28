import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ErrorDetails: Hashable, Sendable, JSON.Coded {
        @Named("errorCode")
        public var errorCode: String?
        public var message: String?

        public init(errorCode: String? = nil, message: String? = nil) {
            self.errorCode = errorCode
            self.message = message
        }
    }
}

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandLink: Hashable, Sendable, JSON.Coded {
        @Named("linkText")
        public var linkText: String?
        @Named("linkType")
        public var linkType: String?
        @Named("showLink")
        public var showLink: String?
        @Named("urlOrMailTo")
        public var urlOrMailTo: String?

        public init(linkText: String? = nil, linkType: String? = nil, showLink: String? = nil, urlOrMailTo: String? = nil) {
            self.linkText = linkText
            self.linkType = linkType
            self.showLink = showLink
            self.urlOrMailTo = urlOrMailTo
        }
    }
}
