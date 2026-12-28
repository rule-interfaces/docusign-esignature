import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeViewDocumentSettings: Hashable, Sendable, JSON.Coded {
        @Named("showEditDocuments")
        public var showEditDocuments: String?
        @Named("showEditDocumentVisibility")
        public var showEditDocumentVisibility: String?
        @Named("showEditPages")
        public var showEditPages: String?
        @Named("showSaveAsDocumentCustomField")
        public var showSaveAsDocumentCustomField: String?

        public init(showEditDocuments: String? = nil, showEditDocumentVisibility: String? = nil, showEditPages: String? = nil, showSaveAsDocumentCustomField: String? = nil) {
            self.showEditDocuments = showEditDocuments
            self.showEditDocumentVisibility = showEditDocumentVisibility
            self.showEditPages = showEditPages
            self.showSaveAsDocumentCustomField = showSaveAsDocumentCustomField
        }
    }
}
