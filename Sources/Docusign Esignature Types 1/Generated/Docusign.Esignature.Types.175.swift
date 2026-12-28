public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PolyLine: Hashable, Sendable, JSON.Coded {
        public var x1: String?
        public var x2: String?
        public var y1: String?
        public var y2: String?

        public init(x1: String? = nil, x2: String? = nil, y1: String? = nil, y2: String? = nil) {
            self.x1 = x1
            self.x2 = x2
            self.y1 = y1
            self.y2 = y2
        }
    }
}
