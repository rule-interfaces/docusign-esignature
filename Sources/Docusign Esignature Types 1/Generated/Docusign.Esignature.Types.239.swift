import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocGenFormFieldRowValue: Hashable, Sendable, JSON.Coded {
        @Named("docGenFormFieldList")
        public var docGenFormFieldList: [Docusign.Esignature.DocGenFormField]?

        public init(docGenFormFieldList: [Docusign.Esignature.DocGenFormField]? = nil) {
            self.docGenFormFieldList = docGenFormFieldList
        }
    }
}
