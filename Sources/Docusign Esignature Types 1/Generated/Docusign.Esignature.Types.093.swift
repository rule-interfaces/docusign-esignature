import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalDocumentSources: Hashable, Sendable, JSON.Coded {
        @Named("boxnetEnabled")
        public var boxnetEnabled: String?
        @Named("boxnetMetadata")
        public var boxnetMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("dropboxEnabled")
        public var dropboxEnabled: String?
        @Named("dropboxMetadata")
        public var dropboxMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("googleDriveEnabled")
        public var googleDriveEnabled: String?
        @Named("googleDriveMetadata")
        public var googleDriveMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("oneDriveEnabled")
        public var oneDriveEnabled: String?
        @Named("oneDriveMetadata")
        public var oneDriveMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("salesforceEnabled")
        public var salesforceEnabled: String?
        @Named("salesforceMetadata")
        public var salesforceMetadata: Docusign.Esignature.SettingsMetadata?

        @inline(never)
        public init(
            boxnetEnabled: String? = nil,
            boxnetMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            dropboxEnabled: String? = nil,
            dropboxMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            googleDriveEnabled: String? = nil,
            googleDriveMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            oneDriveEnabled: String? = nil,
            oneDriveMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            salesforceEnabled: String? = nil,
            salesforceMetadata: Docusign.Esignature.SettingsMetadata? = nil
        ) {
            self.boxnetEnabled = boxnetEnabled
            self.boxnetMetadata = boxnetMetadata
            self.dropboxEnabled = dropboxEnabled
            self.dropboxMetadata = dropboxMetadata
            self.googleDriveEnabled = googleDriveEnabled
            self.googleDriveMetadata = googleDriveMetadata
            self.oneDriveEnabled = oneDriveEnabled
            self.oneDriveMetadata = oneDriveMetadata
            self.salesforceEnabled = salesforceEnabled
            self.salesforceMetadata = salesforceMetadata
        }
    }
}
