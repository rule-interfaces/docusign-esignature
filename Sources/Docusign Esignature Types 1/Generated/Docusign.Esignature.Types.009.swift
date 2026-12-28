import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowngradeRequestBillingInfoResponse: Hashable, Sendable, JSON.Coded {
        @Named("downgradePlanInformation")
        public var downgradePlanInformation: Docusign.Esignature.DowngradePlanUpdateResponse?
        @Named("paymentMethod")
        public var paymentMethod: String?

        public init(downgradePlanInformation: Docusign.Esignature.DowngradePlanUpdateResponse? = nil, paymentMethod: String? = nil) {
            self.downgradePlanInformation = downgradePlanInformation
            self.paymentMethod = paymentMethod
        }
    }
}
