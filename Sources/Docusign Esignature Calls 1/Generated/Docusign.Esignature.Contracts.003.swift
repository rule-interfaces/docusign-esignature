import Coder_Macros
public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Accounts: Accounts.Interface, Sendable {
        public protocol Interface {
            var billingCharges: DocusignEsignatureContracts1.Accounts.BillingCharges { get }
            var billingInvoices: DocusignEsignatureContracts1.Accounts.BillingInvoices { get }
            var billingInvoicesPastDue: DocusignEsignatureContracts1.Accounts.BillingInvoicesPastDue { get }
            var billingPayments: DocusignEsignatureContracts1.Accounts.BillingPayments { get }
            var billingPlan: DocusignEsignatureContracts1.Accounts.BillingPlan { get }
            var brands: DocusignEsignatureContracts1.Accounts.Brands { get }
            var bulkSendBatch: DocusignEsignatureContracts1.Accounts.BulkSendBatch { get }
            var bulkSendLists: DocusignEsignatureContracts1.Accounts.BulkSendLists { get }
            var captiveRecipients: DocusignEsignatureContracts1.Accounts.CaptiveRecipients { get }
            var chunkedUploads: DocusignEsignatureContracts1.Accounts.ChunkedUploads { get }
            var connect: DocusignEsignatureContracts1.Accounts.Connect { get }
            var consumerDisclosure: DocusignEsignatureContracts1.Accounts.ConsumerDisclosure { get }
            var contacts: DocusignEsignatureContracts1.Accounts.Contacts { get }
            var customFields: DocusignEsignatureContracts1.Accounts.CustomFields { get }
            var envelopes: DocusignEsignatureContracts1.Accounts.Envelopes { get }
            var favoriteTemplates: DocusignEsignatureContracts2.Accounts.FavoriteTemplates { get }
            var folders: DocusignEsignatureContracts2.Accounts.Folders { get }
            var groups: DocusignEsignatureContracts2.Accounts.Groups { get }
            var identityVerification: DocusignEsignatureContracts2.Accounts.IdentityVerification { get }
            var paymentGatewayAccounts: DocusignEsignatureContracts2.Accounts.PaymentGatewayAccounts { get }
            var permissionProfiles: DocusignEsignatureContracts2.Accounts.PermissionProfiles { get }
            var powerforms: DocusignEsignatureContracts2.Accounts.Powerforms { get }
            var seals: DocusignEsignatureContracts2.Accounts.Seals { get }
            var searchFolders: DocusignEsignatureContracts2.Accounts.SearchFolders { get }
            var settings: DocusignEsignatureContracts2.Accounts.Settings { get }
            var sharedAccess: DocusignEsignatureContracts2.Accounts.SharedAccess { get }
            var signatureProviders: DocusignEsignatureContracts2.Accounts.SignatureProviders { get }
            var signatures: DocusignEsignatureContracts2.Accounts.Signatures { get }
            var signingGroups: DocusignEsignatureContracts2.Accounts.SigningGroups { get }
            var supportedLanguages: DocusignEsignatureContracts2.Accounts.SupportedLanguages { get }
            var tabDefinitions: DocusignEsignatureContracts2.Accounts.TabDefinitions { get }
            var templates: DocusignEsignatureContracts2.Accounts.Templates { get }
            var unsupportedFileTypes: DocusignEsignatureContracts3.Accounts.UnsupportedFileTypes { get }
            var users: DocusignEsignatureContracts3.Accounts.Users { get }
            var views: DocusignEsignatureContracts3.Accounts.Views { get }
            var watermark: DocusignEsignatureContracts3.Accounts.Watermark { get }
            var workspaces: DocusignEsignatureContracts3.Accounts.Workspaces { get }
            var provisioning: DocusignEsignatureContracts3.Accounts.Provisioning { get }
            func create(_ request: DocusignEsignatureContracts.API.Accounts.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NewAccountSummary
            func get(accountId: String, _ query: DocusignEsignatureContracts.API.Accounts.Request.GetQuery) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountInformation
            func delete(accountId: String, _ query: DocusignEsignatureContracts.API.Accounts.Request.DeleteQuery) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts.API.Accounts: HTTP.Interface {}

extension DocusignEsignatureContracts.API.Accounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        HTTP.Body.json(DocusignEsignatureContracts.API.Accounts.Request.Create.self)
    }
}

extension DocusignEsignatureContracts.API.Accounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("restapi/v2.1/accounts/provisioning")
        "restapi/v2.1/accounts"
        \.accountId
        HTTP.Query.form(DocusignEsignatureContracts.API.Accounts.Request.GetQuery.self)
    }
}

extension DocusignEsignatureContracts.API.Accounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        HTTP.Query.form(DocusignEsignatureContracts.API.Accounts.Request.DeleteQuery.self)
    }
}

extension DocusignEsignatureContracts.API.Accounts {
    public enum Request {}
}

extension DocusignEsignatureContracts.API.Accounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("accountName")
        public var accountName: String?
        @Named("accountSettings")
        public var accountSettings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountSettingsInformation>?
        @Named("addressInformation")
        public var addressInformation: Docusign.Esignature.AccountAddress?
        @Named("creditCardInformation")
        public var creditCardInformation: Docusign.Esignature.CreditCardInformation?
        @Named("directDebitProcessorInformation")
        public var directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation?
        @Named("distributorCode")
        public var distributorCode: String?
        @Named("distributorPassword")
        public var distributorPassword: String?
        @Named("enablePreAuth")
        public var enablePreAuth: String?
        @Named("envelopePartitionId")
        public var envelopePartitionId: String?
        @Named("initialUser")
        public var initialUser: Docusign.Esignature.UserInformation?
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
        @Named("socialAccountInformation")
        public var socialAccountInformation: Docusign.Esignature.SocialAccountInformation?
        @Named("taxExemptId")
        public var taxExemptId: String?

        @inline(never)
        public init(
            accountName: String? = nil,
            accountSettings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountSettingsInformation>? = nil,
            addressInformation: Docusign.Esignature.AccountAddress? = nil,
            creditCardInformation: Docusign.Esignature.CreditCardInformation? = nil,
            directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation? = nil,
            distributorCode: String? = nil,
            distributorPassword: String? = nil,
            enablePreAuth: String? = nil,
            envelopePartitionId: String? = nil,
            initialUser: Docusign.Esignature.UserInformation? = nil,
            paymentMethod: String? = nil,
            paymentProcessor: String? = nil,
            paymentProcessorInformation: Docusign.Esignature.PaymentProcessorInformation? = nil,
            planInformation: Docusign.Esignature.PlanInformation? = nil,
            processPayment: String? = nil,
            referralInformation: Docusign.Esignature.ReferralInformation? = nil,
            socialAccountInformation: Docusign.Esignature.SocialAccountInformation? = nil,
            taxExemptId: String? = nil
        ) {
            self.accountName = accountName
            self.accountSettings = accountSettings
            self.addressInformation = addressInformation
            self.creditCardInformation = creditCardInformation
            self.directDebitProcessorInformation = directDebitProcessorInformation
            self.distributorCode = distributorCode
            self.distributorPassword = distributorPassword
            self.enablePreAuth = enablePreAuth
            self.envelopePartitionId = envelopePartitionId
            self.initialUser = initialUser
            self.paymentMethod = paymentMethod
            self.paymentProcessor = paymentProcessor
            self.paymentProcessorInformation = paymentProcessorInformation
            self.planInformation = planInformation
            self.processPayment = processPayment
            self.referralInformation = referralInformation
            self.socialAccountInformation = socialAccountInformation
            self.taxExemptId = taxExemptId
        }
    }
}

extension DocusignEsignatureContracts.API.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeAccountSettings: String?
        public var includeTrialEligibility: String?

        public init(includeAccountSettings: String? = nil, includeTrialEligibility: String? = nil) {
            self.includeAccountSettings = includeAccountSettings
            self.includeTrialEligibility = includeTrialEligibility
        }
    }
}

extension DocusignEsignatureContracts.API.Accounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var redactUserData: String?

        public init(redactUserData: String? = nil) {
            self.redactUserData = redactUserData
        }
    }
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias BillingCharges = DocusignEsignatureContracts1.Accounts.BillingCharges
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias BillingInvoices = DocusignEsignatureContracts1.Accounts.BillingInvoices
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias BillingInvoicesPastDue = DocusignEsignatureContracts1.Accounts.BillingInvoicesPastDue
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias BillingPayments = DocusignEsignatureContracts1.Accounts.BillingPayments
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias BillingPlan = DocusignEsignatureContracts1.Accounts.BillingPlan
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Brands = DocusignEsignatureContracts1.Accounts.Brands
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias BulkSendBatch = DocusignEsignatureContracts1.Accounts.BulkSendBatch
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias BulkSendLists = DocusignEsignatureContracts1.Accounts.BulkSendLists
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias CaptiveRecipients = DocusignEsignatureContracts1.Accounts.CaptiveRecipients
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias ChunkedUploads = DocusignEsignatureContracts1.Accounts.ChunkedUploads
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Connect = DocusignEsignatureContracts1.Accounts.Connect
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias ConsumerDisclosure = DocusignEsignatureContracts1.Accounts.ConsumerDisclosure
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Contacts = DocusignEsignatureContracts1.Accounts.Contacts
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias CustomFields = DocusignEsignatureContracts1.Accounts.CustomFields
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Envelopes = DocusignEsignatureContracts1.Accounts.Envelopes
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias FavoriteTemplates = DocusignEsignatureContracts2.Accounts.FavoriteTemplates
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Folders = DocusignEsignatureContracts2.Accounts.Folders
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Groups = DocusignEsignatureContracts2.Accounts.Groups
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias IdentityVerification = DocusignEsignatureContracts2.Accounts.IdentityVerification
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias PaymentGatewayAccounts = DocusignEsignatureContracts2.Accounts.PaymentGatewayAccounts
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias PermissionProfiles = DocusignEsignatureContracts2.Accounts.PermissionProfiles
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Powerforms = DocusignEsignatureContracts2.Accounts.Powerforms
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Seals = DocusignEsignatureContracts2.Accounts.Seals
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias SearchFolders = DocusignEsignatureContracts2.Accounts.SearchFolders
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Settings = DocusignEsignatureContracts2.Accounts.Settings
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias SharedAccess = DocusignEsignatureContracts2.Accounts.SharedAccess
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias SignatureProviders = DocusignEsignatureContracts2.Accounts.SignatureProviders
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Signatures = DocusignEsignatureContracts2.Accounts.Signatures
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias SigningGroups = DocusignEsignatureContracts2.Accounts.SigningGroups
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias SupportedLanguages = DocusignEsignatureContracts2.Accounts.SupportedLanguages
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias TabDefinitions = DocusignEsignatureContracts2.Accounts.TabDefinitions
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Templates = DocusignEsignatureContracts2.Accounts.Templates
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias UnsupportedFileTypes = DocusignEsignatureContracts3.Accounts.UnsupportedFileTypes
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Users = DocusignEsignatureContracts3.Accounts.Users
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Views = DocusignEsignatureContracts3.Accounts.Views
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Watermark = DocusignEsignatureContracts3.Accounts.Watermark
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Workspaces = DocusignEsignatureContracts3.Accounts.Workspaces
}

extension DocusignEsignatureContracts.API.Accounts {
    public typealias Provisioning = DocusignEsignatureContracts3.Accounts.Provisioning
}
