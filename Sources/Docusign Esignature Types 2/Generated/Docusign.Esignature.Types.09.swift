import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenFormFields: Hashable, Sendable, JSON.Coded {
        @Named("docGenDocumentStatus")
        public var docGenDocumentStatus: String?
        @Named("docGenErrors")
        public var docGenErrors: [Docusign.Esignature.DocGenSyntaxError]?
        @Named("docGenFormFieldList")
        public var docGenFormFieldList: [Docusign.Esignature.DocGenFormField]?
        @Named("documentId")
        public var documentId: String?

        public init(
            docGenDocumentStatus: String? = nil,
            docGenErrors: [Docusign.Esignature.DocGenSyntaxError]? = nil,
            docGenFormFieldList: [Docusign.Esignature.DocGenFormField]? = nil,
            documentId: String? = nil
        ) {
            self.docGenDocumentStatus = docGenDocumentStatus
            self.docGenErrors = docGenErrors
            self.docGenFormFieldList = docGenFormFieldList
            self.documentId = documentId
        }
    }
}
