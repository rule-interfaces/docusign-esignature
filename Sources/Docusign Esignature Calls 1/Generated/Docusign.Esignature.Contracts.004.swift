public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingPlans: BillingPlans.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPlansResponse
            func get(billingPlanId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPlanResponse
        }
    }
}

extension DocusignEsignatureContracts.API.BillingPlans: HTTP.Interface {}

extension DocusignEsignatureContracts.API.BillingPlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/billing_plans"
    }
}

extension DocusignEsignatureContracts.API.BillingPlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/billing_plans"
        \.billingPlanId
    }
}
