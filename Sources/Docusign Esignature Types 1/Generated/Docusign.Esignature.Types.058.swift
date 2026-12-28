import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BccEmailAddress: Hashable, Sendable, JSON.Coded {
        @Named("bccEmailAddressId")
        public var bccEmailAddressId: String?
        public var email: String?

        public init(bccEmailAddressId: String? = nil, email: String? = nil) {
            self.bccEmailAddressId = bccEmailAddressId
            self.email = email
        }
    }
}
