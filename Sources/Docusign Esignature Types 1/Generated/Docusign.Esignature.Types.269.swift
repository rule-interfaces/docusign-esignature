import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientOption: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var name: String?
        @Named("recipientLabel")
        public var recipientLabel: String?
        @Named("roleName")
        public var roleName: String?
        @Named("signingGroupId")
        public var signingGroupId: String?

        public init(email: String? = nil, name: String? = nil, recipientLabel: String? = nil, roleName: String? = nil, signingGroupId: String? = nil) {
            self.email = email
            self.name = name
            self.recipientLabel = recipientLabel
            self.roleName = roleName
            self.signingGroupId = signingGroupId
        }
    }
}
