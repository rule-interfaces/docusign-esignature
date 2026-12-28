import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SeatDiscount: Hashable, Sendable, JSON.Coded {
        @Named("beginSeatCount")
        public var beginSeatCount: String?
        @Named("discountPercent")
        public var discountPercent: String?
        @Named("endSeatCount")
        public var endSeatCount: String?

        public init(beginSeatCount: String? = nil, discountPercent: String? = nil, endSeatCount: String? = nil) {
            self.beginSeatCount = beginSeatCount
            self.discountPercent = discountPercent
            self.endSeatCount = endSeatCount
        }
    }
}
