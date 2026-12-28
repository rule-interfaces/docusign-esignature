import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientDomain: Hashable, Sendable, JSON.Coded {
        public var active: String?
        @Named("domainCode")
        public var domainCode: String?
        @Named("domainName")
        public var domainName: String?
        @Named("recipientDomainId")
        public var recipientDomainId: String?

        public init(active: String? = nil, domainCode: String? = nil, domainName: String? = nil, recipientDomainId: String? = nil) {
            self.active = active
            self.domainCode = domainCode
            self.domainName = domainName
            self.recipientDomainId = recipientDomainId
        }
    }
}
