import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCodeFormat: Hashable, Sendable, JSON.Coded {
        @Named("formatRequired")
        public var formatRequired: String?
        @Named("formatRequiredMetadata")
        public var formatRequiredMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("letterRequired")
        public var letterRequired: String?
        @Named("letterRequiredMetadata")
        public var letterRequiredMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("minimumLength")
        public var minimumLength: String?
        @Named("minimumLengthMetadata")
        public var minimumLengthMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("numberRequired")
        public var numberRequired: String?
        @Named("numberRequiredMetadata")
        public var numberRequiredMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("specialCharacterRequired")
        public var specialCharacterRequired: String?
        @Named("specialCharacterRequiredMetadata")
        public var specialCharacterRequiredMetadata: Docusign.Esignature.SettingsMetadata?

        @inline(never)
        public init(
            formatRequired: String? = nil,
            formatRequiredMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            letterRequired: String? = nil,
            letterRequiredMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            minimumLength: String? = nil,
            minimumLengthMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            numberRequired: String? = nil,
            numberRequiredMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            specialCharacterRequired: String? = nil,
            specialCharacterRequiredMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.formatRequired = formatRequired
            self.formatRequiredMetadata = formatRequiredMetadata
            self.letterRequired = letterRequired
            self.letterRequiredMetadata = letterRequiredMetadata
            self.minimumLength = minimumLength
            self.minimumLengthMetadata = minimumLengthMetadata
            self.numberRequired = numberRequired
            self.numberRequiredMetadata = numberRequiredMetadata
            self.specialCharacterRequired = specialCharacterRequired
            self.specialCharacterRequiredMetadata = specialCharacterRequiredMetadata
        }
    }
}
