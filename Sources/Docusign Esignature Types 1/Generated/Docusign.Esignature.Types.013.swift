import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectDebitProcessorInformation: Hashable, Sendable, JSON.Coded {
        @Named("bankBranchCode")
        public var bankBranchCode: String?
        @Named("bankCheckDigit")
        public var bankCheckDigit: String?
        @Named("bankCode")
        public var bankCode: String?
        @Named("bankName")
        public var bankName: String?
        @Named("bankTransferAccountName")
        public var bankTransferAccountName: String?
        @Named("bankTransferAccountNumber")
        public var bankTransferAccountNumber: String?
        @Named("bankTransferType")
        public var bankTransferType: String?
        public var country: String?
        public var email: String?
        @Named("firstName")
        public var firstName: String?
        @Named("iBAN")
        public var iBan: String?
        @Named("lastName")
        public var lastName: String?

        public init(
            bankBranchCode: String? = nil,
            bankCheckDigit: String? = nil,
            bankCode: String? = nil,
            bankName: String? = nil,
            bankTransferAccountName: String? = nil,
            bankTransferAccountNumber: String? = nil,
            bankTransferType: String? = nil,
            country: String? = nil,
            email: String? = nil,
            firstName: String? = nil,
            iBan: String? = nil,
            lastName: String? = nil
        ) {
            self.bankBranchCode = bankBranchCode
            self.bankCheckDigit = bankCheckDigit
            self.bankCode = bankCode
            self.bankName = bankName
            self.bankTransferAccountName = bankTransferAccountName
            self.bankTransferAccountNumber = bankTransferAccountNumber
            self.bankTransferType = bankTransferType
            self.country = country
            self.email = email
            self.firstName = firstName
            self.iBan = iBan
            self.lastName = lastName
        }
    }
}
