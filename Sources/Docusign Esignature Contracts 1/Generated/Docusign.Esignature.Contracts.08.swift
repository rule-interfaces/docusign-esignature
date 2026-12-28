import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingPlan: BillingPlan.Interface, Sendable {
        public protocol Interface {
            var creditCard: DocusignEsignatureContracts1.Accounts.BillingPlan.CreditCard { get }
            var downgrade: DocusignEsignatureContracts1.Accounts.BillingPlan.Downgrade { get }
            var purchasedEnvelopes: DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes { get }
            func get(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.BillingPlan.Request.GetQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountBillingPlanResponse
            func update(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.BillingPlan.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.BillingPlan.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPlanUpdateResponse
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "billing_plan"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.BillingPlan.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "billing_plan"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.BillingPlan.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.BillingPlan.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeCreditCardInformation: String?
        public var includeDowngradeInformation: String?
        public var includeMetadata: String?
        public var includeSuccessorPlans: String?
        public var includeTaxExemptId: String?

        public init(
            includeCreditCardInformation: String? = nil,
            includeDowngradeInformation: String? = nil,
            includeMetadata: String? = nil,
            includeSuccessorPlans: String? = nil,
            includeTaxExemptId: String? = nil
        ) {
            self.includeCreditCardInformation = includeCreditCardInformation
            self.includeDowngradeInformation = includeDowngradeInformation
            self.includeMetadata = includeMetadata
            self.includeSuccessorPlans = includeSuccessorPlans
            self.includeTaxExemptId = includeTaxExemptId
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var previewBillingPlan: String?

        public init(previewBillingPlan: String? = nil) {
            self.previewBillingPlan = previewBillingPlan
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.BillingPlan.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("appStoreReceipt")
        public var appStoreReceipt: Docusign.Esignature.AppStoreReceipt?
        @Named("billingAddress")
        public var billingAddress: Docusign.Esignature.AccountAddress?
        @Named("creditCardInformation")
        public var creditCardInformation: Docusign.Esignature.CreditCardInformation?
        @Named("directDebitProcessorInformation")
        public var directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation?
        @Named("downgradeReason")
        public var downgradeReason: String?
        @Named("enablePreAuth")
        public var enablePreAuth: String?
        @Named("enableSupport")
        public var enableSupport: String?
        @Named("includedSeats")
        public var includedSeats: String?
        @Named("incrementalSeats")
        public var incrementalSeats: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("paymentProcessor")
        public var paymentProcessor: String?
        @Named("paymentProcessorInformation")
        public var paymentProcessorInformation: Docusign.Esignature.PaymentProcessorInformation?
        @Named("planInformation")
        public var planInformation: Docusign.Esignature.PlanInformation?
        @Named("processPayment")
        public var processPayment: String?
        @Named("referralInformation")
        public var referralInformation: Docusign.Esignature.ReferralInformation?
        @Named("renewalStatus")
        public var renewalStatus: String?
        @Named("saleDiscountAmount")
        public var saleDiscountAmount: String?
        @Named("saleDiscountFixedAmount")
        public var saleDiscountFixedAmount: String?
        @Named("saleDiscountPercent")
        public var saleDiscountPercent: String?
        @Named("saleDiscountPeriods")
        public var saleDiscountPeriods: String?
        @Named("saleDiscountSeatPriceOverride")
        public var saleDiscountSeatPriceOverride: String?
        @Named("taxExemptId")
        public var taxExemptId: String?

        @inline(never)
        public init(
            appStoreReceipt: Docusign.Esignature.AppStoreReceipt? = nil,
            billingAddress: Docusign.Esignature.AccountAddress? = nil,
            creditCardInformation: Docusign.Esignature.CreditCardInformation? = nil,
            directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation? = nil,
            downgradeReason: String? = nil,
            enablePreAuth: String? = nil,
            enableSupport: String? = nil,
            includedSeats: String? = nil,
            incrementalSeats: String? = nil,
            paymentMethod: String? = nil,
            paymentProcessor: String? = nil,
            paymentProcessorInformation: Docusign.Esignature.PaymentProcessorInformation? = nil,
            planInformation: Docusign.Esignature.PlanInformation? = nil,
            processPayment: String? = nil,
            referralInformation: Docusign.Esignature.ReferralInformation? = nil,
            renewalStatus: String? = nil,
            saleDiscountAmount: String? = nil,
            saleDiscountFixedAmount: String? = nil,
            saleDiscountPercent: String? = nil,
            saleDiscountPeriods: String? = nil,
            saleDiscountSeatPriceOverride: String? = nil,
            taxExemptId: String? = nil
        ) {
            self.appStoreReceipt = appStoreReceipt
            self.billingAddress = billingAddress
            self.creditCardInformation = creditCardInformation
            self.directDebitProcessorInformation = directDebitProcessorInformation
            self.downgradeReason = downgradeReason
            self.enablePreAuth = enablePreAuth
            self.enableSupport = enableSupport
            self.includedSeats = includedSeats
            self.incrementalSeats = incrementalSeats
            self.paymentMethod = paymentMethod
            self.paymentProcessor = paymentProcessor
            self.paymentProcessorInformation = paymentProcessorInformation
            self.planInformation = planInformation
            self.processPayment = processPayment
            self.referralInformation = referralInformation
            self.renewalStatus = renewalStatus
            self.saleDiscountAmount = saleDiscountAmount
            self.saleDiscountFixedAmount = saleDiscountFixedAmount
            self.saleDiscountPercent = saleDiscountPercent
            self.saleDiscountPeriods = saleDiscountPeriods
            self.saleDiscountSeatPriceOverride = saleDiscountSeatPriceOverride
            self.taxExemptId = taxExemptId
        }
    }
}
