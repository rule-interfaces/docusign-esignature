import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateStampProperties: Hashable, Sendable, JSON.Coded {
        @Named("dateAreaHeight")
        public var dateAreaHeight: String?
        @Named("dateAreaWidth")
        public var dateAreaWidth: String?
        @Named("dateAreaX")
        public var dateAreaX: String?
        @Named("dateAreaY")
        public var dateAreaY: String?

        public init(dateAreaHeight: String? = nil, dateAreaWidth: String? = nil, dateAreaX: String? = nil, dateAreaY: String? = nil) {
            self.dateAreaHeight = dateAreaHeight
            self.dateAreaWidth = dateAreaWidth
            self.dateAreaX = dateAreaX
            self.dateAreaY = dateAreaY
        }
    }
}
