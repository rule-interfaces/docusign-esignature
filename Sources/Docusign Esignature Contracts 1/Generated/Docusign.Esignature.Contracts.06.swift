import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.BillingPlan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Downgrade: Downgrade.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DowngradeRequestBillingInfoResponse
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DowngradePlanUpdateResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_plan/downgrade"
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "billing_plan/downgrade"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("downgradeEventType")
        public var downgradeEventType: String?
        @Named("planInformation")
        public var planInformation: Docusign.Esignature.PlanInformation?
        @Named("promoCode")
        public var promoCode: String?
        @Named("saleDiscount")
        public var saleDiscount: String?
        @Named("saleDiscountPeriods")
        public var saleDiscountPeriods: String?
        @Named("saleDiscountType")
        public var saleDiscountType: String?

        public init(
            downgradeEventType: String? = nil,
            planInformation: Docusign.Esignature.PlanInformation? = nil,
            promoCode: String? = nil,
            saleDiscount: String? = nil,
            saleDiscountPeriods: String? = nil,
            saleDiscountType: String? = nil
        ) {
            self.downgradeEventType = downgradeEventType
            self.planInformation = planInformation
            self.promoCode = promoCode
            self.saleDiscount = saleDiscount
            self.saleDiscountPeriods = saleDiscountPeriods
            self.saleDiscountType = saleDiscountType
        }
    }
}
