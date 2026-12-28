import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeEvent: Hashable, Sendable, JSON.Coded {
        @Named("envelopeEventStatusCode")
        public var envelopeEventStatusCode: String?
        @Named("includeDocuments")
        public var includeDocuments: String?

        public init(envelopeEventStatusCode: String? = nil, includeDocuments: String? = nil) {
            self.envelopeEventStatusCode = envelopeEventStatusCode
            self.includeDocuments = includeDocuments
        }
    }
}
