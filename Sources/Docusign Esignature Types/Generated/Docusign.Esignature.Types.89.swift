import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentHtmlDefinition: Hashable, Sendable, JSON.Coded {
        @Named("displayAnchorPrefix")
        public var displayAnchorPrefix: String?
        @Named("displayAnchors")
        public var displayAnchors: [Docusign.Esignature.DocumentHtmlDisplayAnchor]?
        @Named("displayOrder")
        public var displayOrder: String?
        @Named("displayPageNumber")
        public var displayPageNumber: String?
        @Named("documentGuid")
        public var documentGuid: String?
        @Named("documentId")
        public var documentId: String?
        @Named("headerLabel")
        public var headerLabel: String?
        @Named("maxScreenWidth")
        public var maxScreenWidth: String?
        @Named("removeEmptyTags")
        public var removeEmptyTags: String?
        @Named("showMobileOptimizedToggle")
        public var showMobileOptimizedToggle: String?
        public var source: String?

        public init(
            displayAnchorPrefix: String? = nil,
            displayAnchors: [Docusign.Esignature.DocumentHtmlDisplayAnchor]? = nil,
            displayOrder: String? = nil,
            displayPageNumber: String? = nil,
            documentGuid: String? = nil,
            documentId: String? = nil,
            headerLabel: String? = nil,
            maxScreenWidth: String? = nil,
            removeEmptyTags: String? = nil,
            showMobileOptimizedToggle: String? = nil,
            source: String? = nil
        ) {
            self.displayAnchorPrefix = displayAnchorPrefix
            self.displayAnchors = displayAnchors
            self.displayOrder = displayOrder
            self.displayPageNumber = displayPageNumber
            self.documentGuid = documentGuid
            self.documentId = documentId
            self.headerLabel = headerLabel
            self.maxScreenWidth = maxScreenWidth
            self.removeEmptyTags = removeEmptyTags
            self.showMobileOptimizedToggle = showMobileOptimizedToggle
            self.source = source
        }
    }
}
