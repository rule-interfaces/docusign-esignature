import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FavoriteTemplatesContentItem: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("favoritedDate")
        public var favoritedDate: String?
        @Named("templateId")
        public var templateId: String?

        public init(errorDetails: Docusign.Esignature.ErrorDetails? = nil, favoritedDate: String? = nil, templateId: String? = nil) {
            self.errorDetails = errorDetails
            self.favoritedDate = favoritedDate
            self.templateId = templateId
        }
    }
}
