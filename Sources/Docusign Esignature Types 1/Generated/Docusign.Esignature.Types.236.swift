import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JurisdictionSummary: Hashable, Sendable, JSON.Coded {
        @Named("authorizedForIPen")
        public var authorizedForIPen: String?
        @Named("authorizedForRon")
        public var authorizedForRon: String?
        @Named("jurisdictionId")
        public var jurisdictionId: String?
        @Named("jurisdictionName")
        public var jurisdictionName: String?

        public init(authorizedForIPen: String? = nil, authorizedForRon: String? = nil, jurisdictionId: String? = nil, jurisdictionName: String? = nil) {
            self.authorizedForIPen = authorizedForIPen
            self.authorizedForRon = authorizedForRon
            self.jurisdictionId = jurisdictionId
            self.jurisdictionName = jurisdictionName
        }
    }
}
