import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeDocumentsResult: Hashable, Sendable, JSON.Coded {
        @Named("envelopeDocuments")
        public var envelopeDocuments: [Docusign.Esignature.EnvelopeDocument]?
        @Named("envelopeId")
        public var envelopeId: String?

        public init(envelopeDocuments: [Docusign.Esignature.EnvelopeDocument]? = nil, envelopeId: String? = nil) {
            self.envelopeDocuments = envelopeDocuments
            self.envelopeId = envelopeId
        }
    }
}
