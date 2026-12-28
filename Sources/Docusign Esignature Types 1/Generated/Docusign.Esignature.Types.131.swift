import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Jurisdiction: Hashable, Sendable, JSON.Coded {
        @Named("allowSystemCreatedSeal")
        public var allowSystemCreatedSeal: String?
        @Named("allowUserUploadedSeal")
        public var allowUserUploadedSeal: String?
        @Named("commissionIdInSeal")
        public var commissionIdInSeal: String?
        public var county: String?
        @Named("countyInSeal")
        public var countyInSeal: String?
        public var enabled: String?
        @Named("jurisdictionId")
        public var jurisdictionId: String?
        public var name: String?
        @Named("notaryPublicInSeal")
        public var notaryPublicInSeal: String?
        @Named("stateNameInSeal")
        public var stateNameInSeal: String?

        public init(
            allowSystemCreatedSeal: String? = nil,
            allowUserUploadedSeal: String? = nil,
            commissionIdInSeal: String? = nil,
            county: String? = nil,
            countyInSeal: String? = nil,
            enabled: String? = nil,
            jurisdictionId: String? = nil,
            name: String? = nil,
            notaryPublicInSeal: String? = nil,
            stateNameInSeal: String? = nil
        ) {
            self.allowSystemCreatedSeal = allowSystemCreatedSeal
            self.allowUserUploadedSeal = allowUserUploadedSeal
            self.commissionIdInSeal = commissionIdInSeal
            self.county = county
            self.countyInSeal = countyInSeal
            self.enabled = enabled
            self.jurisdictionId = jurisdictionId
            self.name = name
            self.notaryPublicInSeal = notaryPublicInSeal
            self.stateNameInSeal = stateNameInSeal
        }
    }
}
