import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingInvoiceItem: Hashable, Sendable, JSON.Coded {
        @Named("chargeAmount")
        public var chargeAmount: String?
        @Named("chargeName")
        public var chargeName: String?
        @Named("invoiceItemId")
        public var invoiceItemId: String?
        public var quantity: String?
        @Named("taxAmount")
        public var taxAmount: String?
        @Named("taxExemptAmount")
        public var taxExemptAmount: String?
        @Named("unitPrice")
        public var unitPrice: String?

        public init(
            chargeAmount: String? = nil,
            chargeName: String? = nil,
            invoiceItemId: String? = nil,
            quantity: String? = nil,
            taxAmount: String? = nil,
            taxExemptAmount: String? = nil,
            unitPrice: String? = nil
        ) {
            self.chargeAmount = chargeAmount
            self.chargeName = chargeName
            self.invoiceItemId = invoiceItemId
            self.quantity = quantity
            self.taxAmount = taxAmount
            self.taxExemptAmount = taxExemptAmount
            self.unitPrice = unitPrice
        }
    }
}
