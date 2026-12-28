public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenFormFieldOption: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var label: String?
        public var selected: String?
        public var value: String?

        public init(description: String? = nil, label: String? = nil, selected: String? = nil, value: String? = nil) {
            self.description = description
            self.label = label
            self.selected = selected
            self.value = value
        }
    }
}
