import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendingCopyPrefillTab: Hashable, Sendable, JSON.Coded {
        @Named("initialValue")
        public var initialValue: String?
        @Named("tabLabel")
        public var tabLabel: String?

        public init(initialValue: String? = nil, tabLabel: String? = nil) {
            self.initialValue = initialValue
            self.tabLabel = tabLabel
        }
    }
}
