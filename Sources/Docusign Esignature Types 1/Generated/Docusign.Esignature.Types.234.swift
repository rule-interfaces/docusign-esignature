import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkSendingCopyDocGenFormFieldRowValue: Hashable, Sendable, JSON.Coded {
        @Named("docGenFormFieldList")
        public var docGenFormFieldList: [Docusign.Esignature.BulksendingCopyDocGenFormField]?

        public init(docGenFormFieldList: [Docusign.Esignature.BulksendingCopyDocGenFormField]? = nil) {
            self.docGenFormFieldList = docGenFormFieldList
        }
    }
}
