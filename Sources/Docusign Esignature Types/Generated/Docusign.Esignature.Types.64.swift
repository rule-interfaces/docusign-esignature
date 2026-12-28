public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TabMetadataList: Hashable, Sendable, JSON.Coded {
        public var tabs: [Docusign.Esignature.TabMetadata]?

        public init(tabs: [Docusign.Esignature.TabMetadata]? = nil) {
            self.tabs = tabs
        }
    }
}
