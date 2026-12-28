import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartSectionAnchorPosition: Hashable, Sendable, JSON.Coded {
        @Named("pageNumber")
        public var pageNumber: Int32?
        @Named("xPosition")
        public var xPosition: Double?
        @Named("yPosition")
        public var yPosition: Double?

        public init(pageNumber: Int32? = nil, xPosition: Double? = nil, yPosition: Double? = nil) {
            self.pageNumber = pageNumber
            self.xPosition = xPosition
            self.yPosition = yPosition
        }
    }
}
