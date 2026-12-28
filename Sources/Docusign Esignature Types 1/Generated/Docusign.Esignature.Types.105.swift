import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MergeField: Hashable, Sendable, JSON.Coded {
        @Named("allowSenderToEdit")
        public var allowSenderToEdit: String?
        @Named("allowSenderToEditMetadata")
        public var allowSenderToEditMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("configurationType")
        public var configurationType: String?
        @Named("configurationTypeMetadata")
        public var configurationTypeMetadata: Docusign.Esignature.PropertyMetadata?
        public var path: String?
        @Named("pathExtended")
        public var pathExtended: [Docusign.Esignature.PathExtendedElement]?
        @Named("pathExtendedMetadata")
        public var pathExtendedMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("pathMetadata")
        public var pathMetadata: Docusign.Esignature.PropertyMetadata?
        public var row: String?
        @Named("rowMetadata")
        public var rowMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("writeBack")
        public var writeBack: String?
        @Named("writeBackMetadata")
        public var writeBackMetadata: Docusign.Esignature.PropertyMetadata?

        public init(
            allowSenderToEdit: String? = nil,
            allowSenderToEditMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            configurationType: String? = nil,
            configurationTypeMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            path: String? = nil,
            pathExtended: [Docusign.Esignature.PathExtendedElement]? = nil,
            pathExtendedMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            pathMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            row: String? = nil,
            rowMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            writeBack: String? = nil,
            writeBackMetadata: Docusign.Esignature.PropertyMetadata? = nil
        ) {
            self.allowSenderToEdit = allowSenderToEdit
            self.allowSenderToEditMetadata = allowSenderToEditMetadata
            self.configurationType = configurationType
            self.configurationTypeMetadata = configurationTypeMetadata
            self.path = path
            self.pathExtended = pathExtended
            self.pathExtendedMetadata = pathExtendedMetadata
            self.pathMetadata = pathMetadata
            self.row = row
            self.rowMetadata = rowMetadata
            self.writeBack = writeBack
            self.writeBackMetadata = writeBackMetadata
        }
    }
}
