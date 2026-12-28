import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientEvent: Hashable, Sendable, JSON.Coded {
        @Named("includeDocuments")
        public var includeDocuments: String?
        @Named("recipientEventStatusCode")
        public var recipientEventStatusCode: String?

        public init(includeDocuments: String? = nil, recipientEventStatusCode: String? = nil) {
            self.includeDocuments = includeDocuments
            self.recipientEventStatusCode = recipientEventStatusCode
        }
    }
}
