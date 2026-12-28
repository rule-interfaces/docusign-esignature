import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryContactDetails: Hashable, Sendable, JSON.Coded {
        @Named("hasDocusignCertificate")
        public var hasDocusignCertificate: String?
        public var jurisdictions: [Docusign.Esignature.JurisdictionSummary]?

        public init(hasDocusignCertificate: String? = nil, jurisdictions: [Docusign.Esignature.JurisdictionSummary]? = nil) {
            self.hasDocusignCertificate = hasDocusignCertificate
            self.jurisdictions = jurisdictions
        }
    }
}
