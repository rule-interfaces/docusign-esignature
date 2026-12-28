import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MatchBox: Hashable, Sendable, JSON.Coded {
        public var height: String?
        @Named("pageNumber")
        public var pageNumber: String?
        public var width: String?
        @Named("xPosition")
        public var xPosition: String?
        @Named("yPosition")
        public var yPosition: String?

        public init(height: String? = nil, pageNumber: String? = nil, width: String? = nil, xPosition: String? = nil, yPosition: String? = nil) {
            self.height = height
            self.pageNumber = pageNumber
            self.width = width
            self.xPosition = xPosition
            self.yPosition = yPosition
        }
    }
}
