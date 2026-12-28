import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentHtmlCollapsibleDisplaySettings: Hashable, Sendable, JSON.Coded {
        @Named("arrowClosed")
        public var arrowClosed: String?
        @Named("arrowColor")
        public var arrowColor: String?
        @Named("arrowLocation")
        public var arrowLocation: String?
        @Named("arrowOpen")
        public var arrowOpen: String?
        @Named("arrowSize")
        public var arrowSize: String?
        @Named("arrowStyle")
        public var arrowStyle: String?
        @Named("containerStyle")
        public var containerStyle: String?
        @Named("labelStyle")
        public var labelStyle: String?
        @Named("onlyArrowIsClickable")
        public var onlyArrowIsClickable: Bool?
        @Named("outerLabelAndArrowStyle")
        public var outerLabelAndArrowStyle: String?

        public init(
            arrowClosed: String? = nil,
            arrowColor: String? = nil,
            arrowLocation: String? = nil,
            arrowOpen: String? = nil,
            arrowSize: String? = nil,
            arrowStyle: String? = nil,
            containerStyle: String? = nil,
            labelStyle: String? = nil,
            onlyArrowIsClickable: Bool? = nil,
            outerLabelAndArrowStyle: String? = nil
        ) {
            self.arrowClosed = arrowClosed
            self.arrowColor = arrowColor
            self.arrowLocation = arrowLocation
            self.arrowOpen = arrowOpen
            self.arrowSize = arrowSize
            self.arrowStyle = arrowStyle
            self.containerStyle = containerStyle
            self.labelStyle = labelStyle
            self.onlyArrowIsClickable = onlyArrowIsClickable
            self.outerLabelAndArrowStyle = outerLabelAndArrowStyle
        }
    }
}
