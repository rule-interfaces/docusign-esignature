import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomSettingsInformation: Hashable, Sendable, JSON.Coded {
        @Named("customSettings")
        public var customSettings: [Docusign.Esignature.NameValue]?

        public init(customSettings: [Docusign.Esignature.NameValue]? = nil) {
            self.customSettings = customSettings
        }
    }
}
