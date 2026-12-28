import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentHtmlDisplayAnchor: Hashable, Sendable, JSON.Coded {
        @Named("caseSensitive")
        public var caseSensitive: Bool?
        @Named("displaySettings")
        public var displaySettings: Docusign.Esignature.DocumentHtmlDisplaySettings?
        @Named("endAnchor")
        public var endAnchor: String?
        @Named("removeEndAnchor")
        public var removeEndAnchor: Bool?
        @Named("removeStartAnchor")
        public var removeStartAnchor: Bool?
        @Named("startAnchor")
        public var startAnchor: String?

        public init(
            caseSensitive: Bool? = nil,
            displaySettings: Docusign.Esignature.DocumentHtmlDisplaySettings? = nil,
            endAnchor: String? = nil,
            removeEndAnchor: Bool? = nil,
            removeStartAnchor: Bool? = nil,
            startAnchor: String? = nil
        ) {
            self.caseSensitive = caseSensitive
            self.displaySettings = displaySettings
            self.endAnchor = endAnchor
            self.removeEndAnchor = removeEndAnchor
            self.removeStartAnchor = removeStartAnchor
            self.startAnchor = startAnchor
        }
    }
}
