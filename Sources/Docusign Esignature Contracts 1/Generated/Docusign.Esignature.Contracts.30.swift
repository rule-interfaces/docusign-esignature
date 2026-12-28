import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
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
    public struct ConsumerDisclosure: ConsumerDisclosure.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.GetAccountIdQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountConsumerDisclosures
            func get(accountId: String, langCode: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountConsumerDisclosures
            func update(
                accountId: String,
                langCode: String,
                _ query: DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.UpdateQuery,
                _ request: DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConsumerDisclosure
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.GetAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "consumer_disclosure"
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.GetAccountIdQuery.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.GetAccountIdLangCode: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "consumer_disclosure"
        \.langCode
    }
}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "consumer_disclosure"
        \.langCode
        HTTP.Query.form(DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.UpdateQuery.self)
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdQuery: Hashable, Sendable, Form.Coded {
        @Named("langCode")
        public var langCode: String?

        public init(langCode: String? = nil) {
            self.langCode = langCode
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var includeMetadata: String?

        public init(includeMetadata: String? = nil) {
            self.includeMetadata = includeMetadata
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("accountEsignId")
        public var accountEsignId: String?
        @Named("allowCDWithdraw")
        public var allowCdWithdraw: String?
        @Named("allowCDWithdrawMetadata")
        public var allowCdWithdrawMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("changeEmail")
        public var changeEmail: String?
        @Named("changeEmailOther")
        public var changeEmailOther: String?
        @Named("companyName")
        public var companyName: String?
        @Named("companyPhone")
        public var companyPhone: String?
        @Named("copyCostPerPage")
        public var copyCostPerPage: String?
        @Named("copyFeeCollectionMethod")
        public var copyFeeCollectionMethod: String?
        @Named("copyRequestEmail")
        public var copyRequestEmail: String?
        public var custom: String?
        @Named("enableEsign")
        public var enableEsign: String?
        @Named("esignAgreement")
        public var esignAgreement: String?
        @Named("esignText")
        public var esignText: String?
        @Named("languageCode")
        public var languageCode: String?
        @Named("mustAgreeToEsign")
        public var mustAgreeToEsign: String?
        @Named("pdfId")
        public var pdfId: String?
        @Named("useBrand")
        public var useBrand: String?
        @Named("useConsumerDisclosureWithinAccount")
        public var useConsumerDisclosureWithinAccount: String?
        @Named("useConsumerDisclosureWithinAccountMetadata")
        public var useConsumerDisclosureWithinAccountMetadata: Docusign.Esignature.SettingsMetadata?
        @Named("withdrawAddressLine1")
        public var withdrawAddressLine1: String?
        @Named("withdrawAddressLine2")
        public var withdrawAddressLine2: String?
        @Named("withdrawByEmail")
        public var withdrawByEmail: String?
        @Named("withdrawByMail")
        public var withdrawByMail: String?
        @Named("withdrawByPhone")
        public var withdrawByPhone: String?
        @Named("withdrawCity")
        public var withdrawCity: String?
        @Named("withdrawConsequences")
        public var withdrawConsequences: String?
        @Named("withdrawEmail")
        public var withdrawEmail: String?
        @Named("withdrawOther")
        public var withdrawOther: String?
        @Named("withdrawPhone")
        public var withdrawPhone: String?
        @Named("withdrawPostalCode")
        public var withdrawPostalCode: String?
        @Named("withdrawState")
        public var withdrawState: String?

        @inline(never)
        public init(
            accountEsignId: String? = nil,
            allowCdWithdraw: String? = nil,
            allowCdWithdrawMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            changeEmail: String? = nil,
            changeEmailOther: String? = nil,
            companyName: String? = nil,
            companyPhone: String? = nil,
            copyCostPerPage: String? = nil,
            copyFeeCollectionMethod: String? = nil,
            copyRequestEmail: String? = nil,
            custom: String? = nil,
            enableEsign: String? = nil,
            esignAgreement: String? = nil,
            esignText: String? = nil,
            languageCode: String? = nil,
            mustAgreeToEsign: String? = nil,
            pdfId: String? = nil,
            useBrand: String? = nil,
            useConsumerDisclosureWithinAccount: String? = nil,
            useConsumerDisclosureWithinAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
            withdrawAddressLine1: String? = nil,
            withdrawAddressLine2: String? = nil,
            withdrawByEmail: String? = nil,
            withdrawByMail: String? = nil,
            withdrawByPhone: String? = nil,
            withdrawCity: String? = nil,
            withdrawConsequences: String? = nil,
            withdrawEmail: String? = nil,
            withdrawOther: String? = nil,
            withdrawPhone: String? = nil,
            withdrawPostalCode: String? = nil,
            withdrawState: String? = nil
        ) {
            self.accountEsignId = accountEsignId
            self.allowCdWithdraw = allowCdWithdraw
            self.allowCdWithdrawMetadata = allowCdWithdrawMetadata
            self.changeEmail = changeEmail
            self.changeEmailOther = changeEmailOther
            self.companyName = companyName
            self.companyPhone = companyPhone
            self.copyCostPerPage = copyCostPerPage
            self.copyFeeCollectionMethod = copyFeeCollectionMethod
            self.copyRequestEmail = copyRequestEmail
            self.custom = custom
            self.enableEsign = enableEsign
            self.esignAgreement = esignAgreement
            self.esignText = esignText
            self.languageCode = languageCode
            self.mustAgreeToEsign = mustAgreeToEsign
            self.pdfId = pdfId
            self.useBrand = useBrand
            self.useConsumerDisclosureWithinAccount = useConsumerDisclosureWithinAccount
            self.useConsumerDisclosureWithinAccountMetadata = useConsumerDisclosureWithinAccountMetadata
            self.withdrawAddressLine1 = withdrawAddressLine1
            self.withdrawAddressLine2 = withdrawAddressLine2
            self.withdrawByEmail = withdrawByEmail
            self.withdrawByMail = withdrawByMail
            self.withdrawByPhone = withdrawByPhone
            self.withdrawCity = withdrawCity
            self.withdrawConsequences = withdrawConsequences
            self.withdrawEmail = withdrawEmail
            self.withdrawOther = withdrawOther
            self.withdrawPhone = withdrawPhone
            self.withdrawPostalCode = withdrawPostalCode
            self.withdrawState = withdrawState
        }
    }
}
