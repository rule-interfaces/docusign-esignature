import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingChargeResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingChargeItems")
        public var billingChargeItems: [Docusign.Esignature.BillingCharge]?

        public init(billingChargeItems: [Docusign.Esignature.BillingCharge]? = nil) {
            self.billingChargeItems = billingChargeItems
        }
    }
}

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingInvoicesResponse: Hashable, Sendable, JSON.Coded {
        @Named("billingInvoices")
        public var billingInvoices: [Docusign.Esignature.BillingInvoice]?
        @Named("nextUri")
        public var nextUri: String?
        @Named("previousUri")
        public var previousUri: String?

        public init(billingInvoices: [Docusign.Esignature.BillingInvoice]? = nil, nextUri: String? = nil, previousUri: String? = nil) {
            self.billingInvoices = billingInvoices
            self.nextUri = nextUri
            self.previousUri = previousUri
        }
    }
}
