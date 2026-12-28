import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryJournalCredibleWitness: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var name: String?
        @Named("signatureImage")
        public var signatureImage: String?

        public init(address: String? = nil, name: String? = nil, signatureImage: String? = nil) {
            self.address = address
            self.name = name
            self.signatureImage = signatureImage
        }
    }
}
