import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewAccountSummary: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: String?
        @Named("accountIdGuid")
        public var accountIdGuid: String?
        @Named("accountName")
        public var accountName: String?
        @Named("apiPassword")
        public var apiPassword: String?
        @Named("baseUrl")
        public var baseUrl: String?
        @Named("billingPlanPreview")
        public var billingPlanPreview: Docusign.Esignature.BillingPlanPreview?
        @Named("userId")
        public var userId: String?

        public init(
            accountId: String? = nil,
            accountIdGuid: String? = nil,
            accountName: String? = nil,
            apiPassword: String? = nil,
            baseUrl: String? = nil,
            billingPlanPreview: Docusign.Esignature.BillingPlanPreview? = nil,
            userId: String? = nil
        ) {
            self.accountId = accountId
            self.accountIdGuid = accountIdGuid
            self.accountName = accountName
            self.apiPassword = apiPassword
            self.baseUrl = baseUrl
            self.billingPlanPreview = billingPlanPreview
            self.userId = userId
        }
    }
}
