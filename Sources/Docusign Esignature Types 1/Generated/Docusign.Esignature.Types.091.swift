public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalSetting: Hashable, Sendable, JSON.Coded {
        public var metadata: Docusign.Esignature.SettingsMetadata?
        public var name: String?
        public var value: String?

        public init(metadata: Docusign.Esignature.SettingsMetadata? = nil, name: String? = nil, value: String? = nil) {
            self.metadata = metadata
            self.name = name
            self.value = value
        }
    }
}
