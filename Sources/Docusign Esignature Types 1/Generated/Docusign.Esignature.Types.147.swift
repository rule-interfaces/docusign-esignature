import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlanPreview: Hashable, Sendable, JSON.Coded {
        @Named("currencyCode")
        public var currencyCode: String?
        public var invoice: Docusign.Esignature.BillingInvoice?
        @Named("isProrated")
        public var isProrated: String?
        @Named("subtotalAmount")
        public var subtotalAmount: String?
        @Named("taxAmount")
        public var taxAmount: String?
        @Named("totalAmount")
        public var totalAmount: String?

        public init(
            currencyCode: String? = nil,
            invoice: Docusign.Esignature.BillingInvoice? = nil,
            isProrated: String? = nil,
            subtotalAmount: String? = nil,
            taxAmount: String? = nil,
            totalAmount: String? = nil
        ) {
            self.currencyCode = currencyCode
            self.invoice = invoice
            self.isProrated = isProrated
            self.subtotalAmount = subtotalAmount
            self.taxAmount = taxAmount
            self.totalAmount = totalAmount
        }
    }
}
