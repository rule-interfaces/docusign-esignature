import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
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

extension DocusignEsignatureContracts2.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Powerforms: Powerforms.Interface, Sendable {
        public protocol Interface {
            var formData: DocusignEsignatureContracts2.Accounts.Powerforms.FormData { get }
            var senders: DocusignEsignatureContracts2.Accounts.Powerforms.Senders { get }
            func list(
                accountId: String,
                _ query: DocusignEsignatureContracts2.Accounts.Powerforms.Request.ListQuery
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerFormsResponse
            func create(accountId: String, _ request: DocusignEsignatureContracts2.Accounts.Powerforms.Request.Create) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerForm
            func delete(
                accountId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Powerforms.Request.DeleteAccountIdRequest
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerFormsResponse
            func get(accountId: String, powerFormId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerForm
            func update(
                accountId: String,
                powerFormId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Powerforms.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerForm
            func delete(accountId: String, powerFormId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Powerforms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "powerforms"
        HTTP.Query.form(DocusignEsignatureContracts2.Accounts.Powerforms.Request.ListQuery.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "powerforms"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Powerforms.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.DeleteAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "powerforms"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Powerforms.Request.DeleteAccountIdRequest.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/powerforms/senders")
        "restapi/v2.1/accounts"
        \.accountId
        "powerforms"
        \.powerFormId
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "powerforms"
        \.powerFormId
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Powerforms.Request.Update.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.DeleteAccountIdPowerFormId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "powerforms"
        \.powerFormId
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var count: String?
        public var fromDate: String?
        public var order: String?
        public var orderBy: String?
        public var searchFields: String?
        public var searchText: String?
        public var startPosition: String?
        public var toDate: String?

        public init(
            count: String? = nil,
            fromDate: String? = nil,
            order: String? = nil,
            orderBy: String? = nil,
            searchFields: String? = nil,
            searchText: String? = nil,
            startPosition: String? = nil,
            toDate: String? = nil
        ) {
            self.count = count
            self.fromDate = fromDate
            self.order = order
            self.orderBy = orderBy
            self.searchFields = searchFields
            self.searchText = searchText
            self.startPosition = startPosition
            self.toDate = toDate
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        @Named("emailBody")
        public var emailBody: String?
        @Named("emailSubject")
        public var emailSubject: String?
        public var envelopes: [Docusign.Esignature.Envelope]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var instructions: String?
        @Named("isActive")
        public var isActive: String?
        @Named("lastUsed")
        public var lastUsed: String?
        @Named("limitUseInterval")
        public var limitUseInterval: String?
        @Named("limitUseIntervalEnabled")
        public var limitUseIntervalEnabled: String?
        @Named("limitUseIntervalUnits")
        public var limitUseIntervalUnits: String?
        @Named("maxUseEnabled")
        public var maxUseEnabled: String?
        public var name: String?
        @Named("powerFormId")
        public var powerFormId: String?
        @Named("powerFormUrl")
        public var powerFormUrl: String?
        public var recipients: [Docusign.Esignature.PowerFormRecipient]?
        @Named("senderName")
        public var senderName: String?
        @Named("senderUserId")
        public var senderUserId: String?
        @Named("signingMode")
        public var signingMode: String?
        @Named("templateId")
        public var templateId: String?
        @Named("templateName")
        public var templateName: String?
        @Named("timesUsed")
        public var timesUsed: String?
        public var uri: String?
        @Named("usesRemaining")
        public var usesRemaining: String?

        public init(
            createdBy: String? = nil,
            createdDateTime: String? = nil,
            emailBody: String? = nil,
            emailSubject: String? = nil,
            envelopes: [Docusign.Esignature.Envelope]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            instructions: String? = nil,
            isActive: String? = nil,
            lastUsed: String? = nil,
            limitUseInterval: String? = nil,
            limitUseIntervalEnabled: String? = nil,
            limitUseIntervalUnits: String? = nil,
            maxUseEnabled: String? = nil,
            name: String? = nil,
            powerFormId: String? = nil,
            powerFormUrl: String? = nil,
            recipients: [Docusign.Esignature.PowerFormRecipient]? = nil,
            senderName: String? = nil,
            senderUserId: String? = nil,
            signingMode: String? = nil,
            templateId: String? = nil,
            templateName: String? = nil,
            timesUsed: String? = nil,
            uri: String? = nil,
            usesRemaining: String? = nil
        ) {
            self.createdBy = createdBy
            self.createdDateTime = createdDateTime
            self.emailBody = emailBody
            self.emailSubject = emailSubject
            self.envelopes = envelopes
            self.errorDetails = errorDetails
            self.instructions = instructions
            self.isActive = isActive
            self.lastUsed = lastUsed
            self.limitUseInterval = limitUseInterval
            self.limitUseIntervalEnabled = limitUseIntervalEnabled
            self.limitUseIntervalUnits = limitUseIntervalUnits
            self.maxUseEnabled = maxUseEnabled
            self.name = name
            self.powerFormId = powerFormId
            self.powerFormUrl = powerFormUrl
            self.recipients = recipients
            self.senderName = senderName
            self.senderUserId = senderUserId
            self.signingMode = signingMode
            self.templateId = templateId
            self.templateName = templateName
            self.timesUsed = timesUsed
            self.uri = uri
            self.usesRemaining = usesRemaining
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdRequest: Hashable, Sendable, JSON.Coded {
        @Named("powerForms")
        public var powerForms: [Docusign.Esignature.PowerForm]?

        public init(powerForms: [Docusign.Esignature.PowerForm]? = nil) {
            self.powerForms = powerForms
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Powerforms.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createdBy")
        public var createdBy: String?
        @Named("createdDateTime")
        public var createdDateTime: String?
        @Named("emailBody")
        public var emailBody: String?
        @Named("emailSubject")
        public var emailSubject: String?
        public var envelopes: [Docusign.Esignature.Envelope]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var instructions: String?
        @Named("isActive")
        public var isActive: String?
        @Named("lastUsed")
        public var lastUsed: String?
        @Named("limitUseInterval")
        public var limitUseInterval: String?
        @Named("limitUseIntervalEnabled")
        public var limitUseIntervalEnabled: String?
        @Named("limitUseIntervalUnits")
        public var limitUseIntervalUnits: String?
        @Named("maxUseEnabled")
        public var maxUseEnabled: String?
        public var name: String?
        @Named("powerFormId")
        public var powerFormId: String?
        @Named("powerFormUrl")
        public var powerFormUrl: String?
        public var recipients: [Docusign.Esignature.PowerFormRecipient]?
        @Named("senderName")
        public var senderName: String?
        @Named("senderUserId")
        public var senderUserId: String?
        @Named("signingMode")
        public var signingMode: String?
        @Named("templateId")
        public var templateId: String?
        @Named("templateName")
        public var templateName: String?
        @Named("timesUsed")
        public var timesUsed: String?
        public var uri: String?
        @Named("usesRemaining")
        public var usesRemaining: String?

        public init(
            createdBy: String? = nil,
            createdDateTime: String? = nil,
            emailBody: String? = nil,
            emailSubject: String? = nil,
            envelopes: [Docusign.Esignature.Envelope]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            instructions: String? = nil,
            isActive: String? = nil,
            lastUsed: String? = nil,
            limitUseInterval: String? = nil,
            limitUseIntervalEnabled: String? = nil,
            limitUseIntervalUnits: String? = nil,
            maxUseEnabled: String? = nil,
            name: String? = nil,
            powerFormId: String? = nil,
            powerFormUrl: String? = nil,
            recipients: [Docusign.Esignature.PowerFormRecipient]? = nil,
            senderName: String? = nil,
            senderUserId: String? = nil,
            signingMode: String? = nil,
            templateId: String? = nil,
            templateName: String? = nil,
            timesUsed: String? = nil,
            uri: String? = nil,
            usesRemaining: String? = nil
        ) {
            self.createdBy = createdBy
            self.createdDateTime = createdDateTime
            self.emailBody = emailBody
            self.emailSubject = emailSubject
            self.envelopes = envelopes
            self.errorDetails = errorDetails
            self.instructions = instructions
            self.isActive = isActive
            self.lastUsed = lastUsed
            self.limitUseInterval = limitUseInterval
            self.limitUseIntervalEnabled = limitUseIntervalEnabled
            self.limitUseIntervalUnits = limitUseIntervalUnits
            self.maxUseEnabled = maxUseEnabled
            self.name = name
            self.powerFormId = powerFormId
            self.powerFormUrl = powerFormUrl
            self.recipients = recipients
            self.senderName = senderName
            self.senderUserId = senderUserId
            self.signingMode = signingMode
            self.templateId = templateId
            self.templateName = templateName
            self.timesUsed = timesUsed
            self.uri = uri
            self.usesRemaining = usesRemaining
        }
    }
}
