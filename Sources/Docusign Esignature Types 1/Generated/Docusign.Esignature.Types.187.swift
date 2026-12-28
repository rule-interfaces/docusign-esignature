import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentHtmlDisplaySettings: Hashable, Sendable, JSON.Coded {
        @Named("cellStyle")
        public var cellStyle: String?
        @Named("collapsibleSettings")
        public var collapsibleSettings: Docusign.Esignature.DocumentHtmlCollapsibleDisplaySettings?
        public var display: String?
        @Named("displayLabel")
        public var displayLabel: String?
        @Named("displayOrder")
        public var displayOrder: Int32?
        @Named("displayPageNumber")
        public var displayPageNumber: Int32?
        @Named("hideLabelWhenOpened")
        public var hideLabelWhenOpened: Bool?
        @Named("inlineOuterStyle")
        public var inlineOuterStyle: String?
        @Named("labelWhenOpened")
        public var labelWhenOpened: String?
        @Named("preLabel")
        public var preLabel: String?
        @Named("scrollToTopWhenOpened")
        public var scrollToTopWhenOpened: Bool?
        @Named("tableStyle")
        public var tableStyle: String?

        public init(
            cellStyle: String? = nil,
            collapsibleSettings: Docusign.Esignature.DocumentHtmlCollapsibleDisplaySettings? = nil,
            display: String? = nil,
            displayLabel: String? = nil,
            displayOrder: Int32? = nil,
            displayPageNumber: Int32? = nil,
            hideLabelWhenOpened: Bool? = nil,
            inlineOuterStyle: String? = nil,
            labelWhenOpened: String? = nil,
            preLabel: String? = nil,
            scrollToTopWhenOpened: Bool? = nil,
            tableStyle: String? = nil
        ) {
            self.cellStyle = cellStyle
            self.collapsibleSettings = collapsibleSettings
            self.display = display
            self.displayLabel = displayLabel
            self.displayOrder = displayOrder
            self.displayPageNumber = displayPageNumber
            self.hideLabelWhenOpened = hideLabelWhenOpened
            self.inlineOuterStyle = inlineOuterStyle
            self.labelWhenOpened = labelWhenOpened
            self.preLabel = preLabel
            self.scrollToTopWhenOpened = scrollToTopWhenOpened
            self.tableStyle = tableStyle
        }
    }
}
