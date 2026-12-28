import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulksendingCopyDocGenFormField: Hashable, Sendable, JSON.Coded {
        public var name: String?
        @Named("rowValues")
        public var rowValues: [Docusign.Esignature.BulkSendingCopyDocGenFormFieldRowValue]?
        public var value: String?

        public init(name: String? = nil, rowValues: [Docusign.Esignature.BulkSendingCopyDocGenFormFieldRowValue]? = nil, value: String? = nil) {
            self.name = name
            self.rowValues = rowValues
            self.value = value
        }
    }
}
