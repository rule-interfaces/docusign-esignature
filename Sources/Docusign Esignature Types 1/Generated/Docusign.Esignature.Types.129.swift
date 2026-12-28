import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProvisioningInformation: Hashable, Sendable, JSON.Coded {
        @Named("defaultConnectionId")
        public var defaultConnectionId: String?
        @Named("defaultPlanId")
        public var defaultPlanId: String?
        @Named("distributorCode")
        public var distributorCode: String?
        @Named("distributorPassword")
        public var distributorPassword: String?
        @Named("passwordRuleText")
        public var passwordRuleText: String?
        @Named("planPromotionText")
        public var planPromotionText: String?
        @Named("purchaseOrderOrPromAllowed")
        public var purchaseOrderOrPromAllowed: String?

        public init(
            defaultConnectionId: String? = nil,
            defaultPlanId: String? = nil,
            distributorCode: String? = nil,
            distributorPassword: String? = nil,
            passwordRuleText: String? = nil,
            planPromotionText: String? = nil,
            purchaseOrderOrPromAllowed: String? = nil
        ) {
            self.defaultConnectionId = defaultConnectionId
            self.defaultPlanId = defaultPlanId
            self.distributorCode = distributorCode
            self.distributorPassword = distributorPassword
            self.passwordRuleText = passwordRuleText
            self.planPromotionText = planPromotionText
            self.purchaseOrderOrPromAllowed = purchaseOrderOrPromAllowed
        }
    }
}
