import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connect: Connect.Interface, Sendable {
        public protocol Interface {
            var all: DocusignEsignatureContracts1.Accounts.Connect.All { get }
            var users: DocusignEsignatureContracts1.Accounts.Connect.Users { get }
            var envelopes: DocusignEsignatureContracts1.Accounts.Connect.Envelopes { get }
            var failures: DocusignEsignatureContracts1.Accounts.Connect.Failures { get }
            var logs: DocusignEsignatureContracts1.Accounts.Connect.Logs { get }
            var oauth: DocusignEsignatureContracts1.Accounts.Connect.Oauth { get }
            var secret: DocusignEsignatureContracts1.Accounts.Connect.Secret { get }
            func list(accountId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectConfigResults
            func create(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Connect.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectCustomConfiguration
            func update(
                accountId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Connect.Request.Update
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectCustomConfiguration
            func get(accountId: String, connectId: String) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectConfigResults
            func delete(accountId: String, connectId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "connect"
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "connect"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Connect.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "connect"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Connect.Request.Update.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/connect/failures", "restapi/v2.1/accounts/{}/connect/logs", "restapi/v2.1/accounts/{}/connect/oauth", "restapi/v2.1/accounts/{}/connect/secret")
        "restapi/v2.1/accounts"
        \.accountId
        "connect"
        \.connectId
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/connect/logs", "restapi/v2.1/accounts/{}/connect/oauth")
        "restapi/v2.1/accounts"
        \.accountId
        "connect"
        \.connectId
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Connect.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("allowEnvelopePublish")
        public var allowEnvelopePublish: String?
        @Named("allowSalesforcePublish")
        public var allowSalesforcePublish: String?
        @Named("allUsers")
        public var allUsers: String?
        @Named("allUsersExcept")
        public var allUsersExcept: String?
        @Named("configurationType")
        public var configurationType: String?
        @Named("connectId")
        public var connectId: String?
        @Named("deliveryMode")
        public var deliveryMode: String?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("enableLog")
        public var enableLog: String?
        @Named("enableOAuthPerConfiguration")
        public var enableOAuthPerConfiguration: String?
        @Named("envelopeEvents")
        public var envelopeEvents: [String]?
        @Named("eventData")
        public var eventData: Docusign.Esignature.ConnectEventData?
        public var events: [String]?
        @Named("externalFolderId")
        public var externalFolderId: String?
        @Named("externalFolderLabel")
        public var externalFolderLabel: String?
        @Named("groupIds")
        public var groupIds: [String]?
        @Named("includeCertificateOfCompletion")
        public var includeCertificateOfCompletion: String?
        @Named("includeCertSoapHeader")
        public var includeCertSoapHeader: String?
        @Named("includeDocumentFields")
        public var includeDocumentFields: String?
        @Named("includeDocuments")
        public var includeDocuments: String?
        @Named("includeEnvelopeVoidReason")
        public var includeEnvelopeVoidReason: String?
        @Named("includeHMAC")
        public var includeHmac: String?
        @Named("includeOAuth")
        public var includeOAuth: String?
        @Named("includeSenderAccountasCustomField")
        public var includeSenderAccountasCustomField: String?
        @Named("includeTimeZoneInformation")
        public var includeTimeZoneInformation: String?
        @Named("integratorManaged")
        public var integratorManaged: String?
        public var name: String?
        @Named("oAuthConfiguration")
        public var oAuthConfiguration: Docusign.Esignature.ConnectOAuthConfig?
        public var password: String?
        @Named("pausePublish")
        public var pausePublish: String?
        @Named("recipientEvents")
        public var recipientEvents: [String]?
        @Named("requireMutualTls")
        public var requireMutualTls: String?
        @Named("requiresAcknowledgement")
        public var requiresAcknowledgement: String?
        @Named("salesforceApiVersion")
        public var salesforceApiVersion: String?
        @Named("salesforceAuthcode")
        public var salesforceAuthcode: String?
        @Named("salesforceCallBackUrl")
        public var salesforceCallBackUrl: String?
        @Named("salesforceDocumentsAsContentFiles")
        public var salesforceDocumentsAsContentFiles: String?
        @Named("senderOverride")
        public var senderOverride: String?
        @Named("senderSelectableItems")
        public var senderSelectableItems: [String]?
        @Named("sfObjects")
        public var sfObjects: [Docusign.Esignature.ConnectSalesforceObject]?
        @Named("signMessageWithX509Certificate")
        public var signMessageWithX509Certificate: String?
        @Named("soapNamespace")
        public var soapNamespace: String?
        @Named("urlToPublishTo")
        public var urlToPublishTo: String?
        @Named("userIds")
        public var userIds: [String]?
        @Named("userName")
        public var userName: String?
        @Named("useSoapInterface")
        public var useSoapInterface: String?

        @inline(never)
        public init(
            allowEnvelopePublish: String? = nil,
            allowSalesforcePublish: String? = nil,
            allUsers: String? = nil,
            allUsersExcept: String? = nil,
            configurationType: String? = nil,
            connectId: String? = nil,
            deliveryMode: String? = nil,
            disabledBy: String? = nil,
            enableLog: String? = nil,
            enableOAuthPerConfiguration: String? = nil,
            envelopeEvents: [String]? = nil,
            eventData: Docusign.Esignature.ConnectEventData? = nil,
            events: [String]? = nil,
            externalFolderId: String? = nil,
            externalFolderLabel: String? = nil,
            groupIds: [String]? = nil,
            includeCertificateOfCompletion: String? = nil,
            includeCertSoapHeader: String? = nil,
            includeDocumentFields: String? = nil,
            includeDocuments: String? = nil,
            includeEnvelopeVoidReason: String? = nil,
            includeHmac: String? = nil,
            includeOAuth: String? = nil,
            includeSenderAccountasCustomField: String? = nil,
            includeTimeZoneInformation: String? = nil,
            integratorManaged: String? = nil,
            name: String? = nil,
            oAuthConfiguration: Docusign.Esignature.ConnectOAuthConfig? = nil,
            password: String? = nil,
            pausePublish: String? = nil,
            recipientEvents: [String]? = nil,
            requireMutualTls: String? = nil,
            requiresAcknowledgement: String? = nil,
            salesforceApiVersion: String? = nil,
            salesforceAuthcode: String? = nil,
            salesforceCallBackUrl: String? = nil,
            salesforceDocumentsAsContentFiles: String? = nil,
            senderOverride: String? = nil,
            senderSelectableItems: [String]? = nil,
            sfObjects: [Docusign.Esignature.ConnectSalesforceObject]? = nil,
            signMessageWithX509Certificate: String? = nil,
            soapNamespace: String? = nil,
            urlToPublishTo: String? = nil,
            userIds: [String]? = nil,
            userName: String? = nil,
            useSoapInterface: String? = nil
        ) {
            self.allowEnvelopePublish = allowEnvelopePublish
            self.allowSalesforcePublish = allowSalesforcePublish
            self.allUsers = allUsers
            self.allUsersExcept = allUsersExcept
            self.configurationType = configurationType
            self.connectId = connectId
            self.deliveryMode = deliveryMode
            self.disabledBy = disabledBy
            self.enableLog = enableLog
            self.enableOAuthPerConfiguration = enableOAuthPerConfiguration
            self.envelopeEvents = envelopeEvents
            self.eventData = eventData
            self.events = events
            self.externalFolderId = externalFolderId
            self.externalFolderLabel = externalFolderLabel
            self.groupIds = groupIds
            self.includeCertificateOfCompletion = includeCertificateOfCompletion
            self.includeCertSoapHeader = includeCertSoapHeader
            self.includeDocumentFields = includeDocumentFields
            self.includeDocuments = includeDocuments
            self.includeEnvelopeVoidReason = includeEnvelopeVoidReason
            self.includeHmac = includeHmac
            self.includeOAuth = includeOAuth
            self.includeSenderAccountasCustomField = includeSenderAccountasCustomField
            self.includeTimeZoneInformation = includeTimeZoneInformation
            self.integratorManaged = integratorManaged
            self.name = name
            self.oAuthConfiguration = oAuthConfiguration
            self.password = password
            self.pausePublish = pausePublish
            self.recipientEvents = recipientEvents
            self.requireMutualTls = requireMutualTls
            self.requiresAcknowledgement = requiresAcknowledgement
            self.salesforceApiVersion = salesforceApiVersion
            self.salesforceAuthcode = salesforceAuthcode
            self.salesforceCallBackUrl = salesforceCallBackUrl
            self.salesforceDocumentsAsContentFiles = salesforceDocumentsAsContentFiles
            self.senderOverride = senderOverride
            self.senderSelectableItems = senderSelectableItems
            self.sfObjects = sfObjects
            self.signMessageWithX509Certificate = signMessageWithX509Certificate
            self.soapNamespace = soapNamespace
            self.urlToPublishTo = urlToPublishTo
            self.userIds = userIds
            self.userName = userName
            self.useSoapInterface = useSoapInterface
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("allowEnvelopePublish")
        public var allowEnvelopePublish: String?
        @Named("allowSalesforcePublish")
        public var allowSalesforcePublish: String?
        @Named("allUsers")
        public var allUsers: String?
        @Named("allUsersExcept")
        public var allUsersExcept: String?
        @Named("configurationType")
        public var configurationType: String?
        @Named("connectId")
        public var connectId: String?
        @Named("deliveryMode")
        public var deliveryMode: String?
        @Named("disabledBy")
        public var disabledBy: String?
        @Named("enableLog")
        public var enableLog: String?
        @Named("enableOAuthPerConfiguration")
        public var enableOAuthPerConfiguration: String?
        @Named("envelopeEvents")
        public var envelopeEvents: [String]?
        @Named("eventData")
        public var eventData: Docusign.Esignature.ConnectEventData?
        public var events: [String]?
        @Named("externalFolderId")
        public var externalFolderId: String?
        @Named("externalFolderLabel")
        public var externalFolderLabel: String?
        @Named("groupIds")
        public var groupIds: [String]?
        @Named("includeCertificateOfCompletion")
        public var includeCertificateOfCompletion: String?
        @Named("includeCertSoapHeader")
        public var includeCertSoapHeader: String?
        @Named("includeDocumentFields")
        public var includeDocumentFields: String?
        @Named("includeDocuments")
        public var includeDocuments: String?
        @Named("includeEnvelopeVoidReason")
        public var includeEnvelopeVoidReason: String?
        @Named("includeHMAC")
        public var includeHmac: String?
        @Named("includeOAuth")
        public var includeOAuth: String?
        @Named("includeSenderAccountasCustomField")
        public var includeSenderAccountasCustomField: String?
        @Named("includeTimeZoneInformation")
        public var includeTimeZoneInformation: String?
        @Named("integratorManaged")
        public var integratorManaged: String?
        public var name: String?
        @Named("oAuthConfiguration")
        public var oAuthConfiguration: Docusign.Esignature.ConnectOAuthConfig?
        public var password: String?
        @Named("pausePublish")
        public var pausePublish: String?
        @Named("recipientEvents")
        public var recipientEvents: [String]?
        @Named("requireMutualTls")
        public var requireMutualTls: String?
        @Named("requiresAcknowledgement")
        public var requiresAcknowledgement: String?
        @Named("salesforceApiVersion")
        public var salesforceApiVersion: String?
        @Named("salesforceAuthcode")
        public var salesforceAuthcode: String?
        @Named("salesforceCallBackUrl")
        public var salesforceCallBackUrl: String?
        @Named("salesforceDocumentsAsContentFiles")
        public var salesforceDocumentsAsContentFiles: String?
        @Named("senderOverride")
        public var senderOverride: String?
        @Named("senderSelectableItems")
        public var senderSelectableItems: [String]?
        @Named("sfObjects")
        public var sfObjects: [Docusign.Esignature.ConnectSalesforceObject]?
        @Named("signMessageWithX509Certificate")
        public var signMessageWithX509Certificate: String?
        @Named("soapNamespace")
        public var soapNamespace: String?
        @Named("urlToPublishTo")
        public var urlToPublishTo: String?
        @Named("userIds")
        public var userIds: [String]?
        @Named("userName")
        public var userName: String?
        @Named("useSoapInterface")
        public var useSoapInterface: String?

        @inline(never)
        public init(
            allowEnvelopePublish: String? = nil,
            allowSalesforcePublish: String? = nil,
            allUsers: String? = nil,
            allUsersExcept: String? = nil,
            configurationType: String? = nil,
            connectId: String? = nil,
            deliveryMode: String? = nil,
            disabledBy: String? = nil,
            enableLog: String? = nil,
            enableOAuthPerConfiguration: String? = nil,
            envelopeEvents: [String]? = nil,
            eventData: Docusign.Esignature.ConnectEventData? = nil,
            events: [String]? = nil,
            externalFolderId: String? = nil,
            externalFolderLabel: String? = nil,
            groupIds: [String]? = nil,
            includeCertificateOfCompletion: String? = nil,
            includeCertSoapHeader: String? = nil,
            includeDocumentFields: String? = nil,
            includeDocuments: String? = nil,
            includeEnvelopeVoidReason: String? = nil,
            includeHmac: String? = nil,
            includeOAuth: String? = nil,
            includeSenderAccountasCustomField: String? = nil,
            includeTimeZoneInformation: String? = nil,
            integratorManaged: String? = nil,
            name: String? = nil,
            oAuthConfiguration: Docusign.Esignature.ConnectOAuthConfig? = nil,
            password: String? = nil,
            pausePublish: String? = nil,
            recipientEvents: [String]? = nil,
            requireMutualTls: String? = nil,
            requiresAcknowledgement: String? = nil,
            salesforceApiVersion: String? = nil,
            salesforceAuthcode: String? = nil,
            salesforceCallBackUrl: String? = nil,
            salesforceDocumentsAsContentFiles: String? = nil,
            senderOverride: String? = nil,
            senderSelectableItems: [String]? = nil,
            sfObjects: [Docusign.Esignature.ConnectSalesforceObject]? = nil,
            signMessageWithX509Certificate: String? = nil,
            soapNamespace: String? = nil,
            urlToPublishTo: String? = nil,
            userIds: [String]? = nil,
            userName: String? = nil,
            useSoapInterface: String? = nil
        ) {
            self.allowEnvelopePublish = allowEnvelopePublish
            self.allowSalesforcePublish = allowSalesforcePublish
            self.allUsers = allUsers
            self.allUsersExcept = allUsersExcept
            self.configurationType = configurationType
            self.connectId = connectId
            self.deliveryMode = deliveryMode
            self.disabledBy = disabledBy
            self.enableLog = enableLog
            self.enableOAuthPerConfiguration = enableOAuthPerConfiguration
            self.envelopeEvents = envelopeEvents
            self.eventData = eventData
            self.events = events
            self.externalFolderId = externalFolderId
            self.externalFolderLabel = externalFolderLabel
            self.groupIds = groupIds
            self.includeCertificateOfCompletion = includeCertificateOfCompletion
            self.includeCertSoapHeader = includeCertSoapHeader
            self.includeDocumentFields = includeDocumentFields
            self.includeDocuments = includeDocuments
            self.includeEnvelopeVoidReason = includeEnvelopeVoidReason
            self.includeHmac = includeHmac
            self.includeOAuth = includeOAuth
            self.includeSenderAccountasCustomField = includeSenderAccountasCustomField
            self.includeTimeZoneInformation = includeTimeZoneInformation
            self.integratorManaged = integratorManaged
            self.name = name
            self.oAuthConfiguration = oAuthConfiguration
            self.password = password
            self.pausePublish = pausePublish
            self.recipientEvents = recipientEvents
            self.requireMutualTls = requireMutualTls
            self.requiresAcknowledgement = requiresAcknowledgement
            self.salesforceApiVersion = salesforceApiVersion
            self.salesforceAuthcode = salesforceAuthcode
            self.salesforceCallBackUrl = salesforceCallBackUrl
            self.salesforceDocumentsAsContentFiles = salesforceDocumentsAsContentFiles
            self.senderOverride = senderOverride
            self.senderSelectableItems = senderSelectableItems
            self.sfObjects = sfObjects
            self.signMessageWithX509Certificate = signMessageWithX509Certificate
            self.soapNamespace = soapNamespace
            self.urlToPublishTo = urlToPublishTo
            self.userIds = userIds
            self.userName = userName
            self.useSoapInterface = useSoapInterface
        }
    }
}
