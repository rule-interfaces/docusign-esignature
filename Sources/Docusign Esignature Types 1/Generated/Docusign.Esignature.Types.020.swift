import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandLogoIds: Hashable, Sendable, JSON.Coded {
        @Named("emailLogoId")
        public var emailLogoId: String?
        @Named("primaryLogoId")
        public var primaryLogoId: String?
        @Named("secondaryLogoId")
        public var secondaryLogoId: String?

        public init(emailLogoId: String? = nil, primaryLogoId: String? = nil, secondaryLogoId: String? = nil) {
            self.emailLogoId = emailLogoId
            self.primaryLogoId = primaryLogoId
            self.secondaryLogoId = secondaryLogoId
        }
    }
}
