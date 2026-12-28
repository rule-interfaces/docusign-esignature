import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PlanInformation: Hashable, Sendable, JSON.Coded {
        @Named("addOns")
        public var addOns: [Docusign.Esignature.AddOn]?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("freeTrialDaysOverride")
        public var freeTrialDaysOverride: String?
        @Named("planFeatureSets")
        public var planFeatureSets: [Docusign.Esignature.FeatureSet]?
        @Named("planId")
        public var planId: String?
        @Named("recipientDomains")
        public var recipientDomains: [Docusign.Esignature.RecipientDomain]?

        public init(
            addOns: [Docusign.Esignature.AddOn]? = nil,
            currencyCode: String? = nil,
            freeTrialDaysOverride: String? = nil,
            planFeatureSets: [Docusign.Esignature.FeatureSet]? = nil,
            planId: String? = nil,
            recipientDomains: [Docusign.Esignature.RecipientDomain]? = nil
        ) {
            self.addOns = addOns
            self.currencyCode = currencyCode
            self.freeTrialDaysOverride = freeTrialDaysOverride
            self.planFeatureSets = planFeatureSets
            self.planId = planId
            self.recipientDomains = recipientDomains
        }
    }
}
