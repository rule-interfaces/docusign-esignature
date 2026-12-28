import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSettings: Hashable, Sendable, JSON.Coded {
        @Named("bccEmailAddresses")
        public var bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]?
        @Named("replyEmailAddressOverride")
        public var replyEmailAddressOverride: String?
        @Named("replyEmailNameOverride")
        public var replyEmailNameOverride: String?

        public init(bccEmailAddresses: [Docusign.Esignature.BccEmailAddress]? = nil, replyEmailAddressOverride: String? = nil, replyEmailNameOverride: String? = nil) {
            self.bccEmailAddresses = bccEmailAddresses
            self.replyEmailAddressOverride = replyEmailAddressOverride
            self.replyEmailNameOverride = replyEmailNameOverride
        }
    }
}
