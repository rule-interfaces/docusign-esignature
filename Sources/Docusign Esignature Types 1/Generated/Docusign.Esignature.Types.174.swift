import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphicsContext: Hashable, Sendable, JSON.Coded {
        @Named("fillColor")
        public var fillColor: String?
        @Named("lineColor")
        public var lineColor: String?
        @Named("lineWeight")
        public var lineWeight: String?

        public init(fillColor: String? = nil, lineColor: String? = nil, lineWeight: String? = nil) {
            self.fillColor = fillColor
            self.lineColor = lineColor
            self.lineWeight = lineWeight
        }
    }
}
