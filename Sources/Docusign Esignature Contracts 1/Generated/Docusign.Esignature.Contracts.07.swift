import Coder_Macros
public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.BillingPlan {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PurchasedEnvelopes: PurchasedEnvelopes.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, _ request: DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes.Request.Update) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "billing_plan/purchased_envelopes"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var amount: String?
        @Named("appName")
        public var appName: String?
        @Named("currencyCode")
        public var currencyCode: String?
        public var platform: String?
        @Named("productId")
        public var productId: String?
        public var quantity: String?
        @Named("receiptData")
        public var receiptData: String?
        @Named("storeName")
        public var storeName: String?
        @Named("transactionId")
        public var transactionId: String?

        public init(
            amount: String? = nil,
            appName: String? = nil,
            currencyCode: String? = nil,
            platform: String? = nil,
            productId: String? = nil,
            quantity: String? = nil,
            receiptData: String? = nil,
            storeName: String? = nil,
            transactionId: String? = nil
        ) {
            self.amount = amount
            self.appName = appName
            self.currencyCode = currencyCode
            self.platform = platform
            self.productId = productId
            self.quantity = quantity
            self.receiptData = receiptData
            self.storeName = storeName
            self.transactionId = transactionId
        }
    }
}
