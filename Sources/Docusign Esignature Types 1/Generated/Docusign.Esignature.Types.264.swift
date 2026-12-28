public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaletteItemSettings: Hashable, Sendable, JSON.Coded {
        public var show: String?

        public init(show: String? = nil) {
            self.show = show
        }
    }
}
