import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryJurisdiction: Hashable, Sendable, JSON.Coded {
        @Named("commissionExpiration")
        public var commissionExpiration: String?
        @Named("commissionId")
        public var commissionId: String?
        public var county: String?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var jurisdiction: Docusign.Esignature.Jurisdiction?
        @Named("registeredName")
        public var registeredName: String?
        @Named("sealType")
        public var sealType: String?

        public init(
            commissionExpiration: String? = nil,
            commissionId: String? = nil,
            county: String? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            jurisdiction: Docusign.Esignature.Jurisdiction? = nil,
            registeredName: String? = nil,
            sealType: String? = nil
        ) {
            self.commissionExpiration = commissionExpiration
            self.commissionId = commissionId
            self.county = county
            self.errorDetails = errorDetails
            self.jurisdiction = jurisdiction
            self.registeredName = registeredName
            self.sealType = sealType
        }
    }
}
