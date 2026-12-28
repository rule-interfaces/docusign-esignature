import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingInvoice: Hashable, Sendable, JSON.Coded {
        public var amount: String?
        public var balance: String?
        @Named("dueDate")
        public var dueDate: String?
        @Named("invoiceId")
        public var invoiceId: String?
        @Named("invoiceItems")
        public var invoiceItems: [Docusign.Esignature.BillingInvoiceItem]?
        @Named("invoiceNumber")
        public var invoiceNumber: String?
        @Named("invoiceUri")
        public var invoiceUri: String?
        @Named("nonTaxableAmount")
        public var nonTaxableAmount: String?
        @Named("pdfAvailable")
        public var pdfAvailable: String?
        @Named("taxableAmount")
        public var taxableAmount: String?

        public init(
            amount: String? = nil,
            balance: String? = nil,
            dueDate: String? = nil,
            invoiceId: String? = nil,
            invoiceItems: [Docusign.Esignature.BillingInvoiceItem]? = nil,
            invoiceNumber: String? = nil,
            invoiceUri: String? = nil,
            nonTaxableAmount: String? = nil,
            pdfAvailable: String? = nil,
            taxableAmount: String? = nil
        ) {
            self.amount = amount
            self.balance = balance
            self.dueDate = dueDate
            self.invoiceId = invoiceId
            self.invoiceItems = invoiceItems
            self.invoiceNumber = invoiceNumber
            self.invoiceUri = invoiceUri
            self.nonTaxableAmount = nonTaxableAmount
            self.pdfAvailable = pdfAvailable
            self.taxableAmount = taxableAmount
        }
    }
}
