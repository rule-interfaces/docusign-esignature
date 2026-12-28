import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingInvoicesSummary: Hashable, Sendable, JSON.Coded {
        @Named("accountBalance")
        public var accountBalance: String?
        @Named("billingInvoices")
        public var billingInvoices: [Docusign.Esignature.BillingInvoice]?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("pastDueBalance")
        public var pastDueBalance: String?
        @Named("paymentAllowed")
        public var paymentAllowed: String?

        public init(
            accountBalance: String? = nil,
            billingInvoices: [Docusign.Esignature.BillingInvoice]? = nil,
            currencyCode: String? = nil,
            pastDueBalance: String? = nil,
            paymentAllowed: String? = nil
        ) {
            self.accountBalance = accountBalance
            self.billingInvoices = billingInvoices
            self.currencyCode = currencyCode
            self.pastDueBalance = pastDueBalance
            self.paymentAllowed = paymentAllowed
        }
    }
}
