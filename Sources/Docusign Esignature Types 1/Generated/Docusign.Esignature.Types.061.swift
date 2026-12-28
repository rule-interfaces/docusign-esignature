import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentVisibility: Hashable, Sendable, JSON.Coded {
        @Named("documentId")
        public var documentId: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("recipientId")
        public var recipientId: String?
        public var rights: String?
        public var visible: String?

        public init(documentId: String? = nil, errorDetails: Docusign.Esignature.ErrorDetails? = nil, recipientId: String? = nil, rights: String? = nil, visible: String? = nil) {
            self.documentId = documentId
            self.errorDetails = errorDetails
            self.recipientId = recipientId
            self.rights = rights
            self.visible = visible
        }
    }
}
