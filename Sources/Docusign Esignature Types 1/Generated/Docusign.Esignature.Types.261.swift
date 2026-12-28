import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryJournalMetaData: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        @Named("credibleWitnesses")
        public var credibleWitnesses: [Docusign.Esignature.NotaryJournalCredibleWitness]?
        @Named("signatureImage")
        public var signatureImage: String?
        @Named("signerIdType")
        public var signerIdType: String?

        public init(comment: String? = nil, credibleWitnesses: [Docusign.Esignature.NotaryJournalCredibleWitness]? = nil, signatureImage: String? = nil, signerIdType: String? = nil) {
            self.comment = comment
            self.credibleWitnesses = credibleWitnesses
            self.signatureImage = signatureImage
            self.signerIdType = signerIdType
        }
    }
}
