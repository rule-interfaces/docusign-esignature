import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FavoriteTemplatesInfo: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("favoriteTemplates")
        public var favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]?
        @Named("templatesUpdatedCount")
        public var templatesUpdatedCount: Int32?

        public init(errorDetails: Docusign.Esignature.ErrorDetails? = nil, favoriteTemplates: [Docusign.Esignature.FavoriteTemplatesContentItem]? = nil, templatesUpdatedCount: Int32? = nil) {
            self.errorDetails = errorDetails
            self.favoriteTemplates = favoriteTemplates
            self.templatesUpdatedCount = templatesUpdatedCount
        }
    }
}
