import Coder_Macros
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recipient: Recipient.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                envelopeId: String,
                _ request: DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeViews
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "views/recipient"
        HTTP.Body.json(DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient.Request.Create.self)
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient {
    public enum Request {}
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.Views.Recipient.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("assertionId")
        public var assertionId: String?
        @Named("authenticationInstant")
        public var authenticationInstant: String?
        @Named("authenticationMethod")
        public var authenticationMethod: String?
        @Named("clientURLs")
        public var clientUrls: Docusign.Esignature.RecipientTokenClientURLs?
        @Named("clientUserId")
        public var clientUserId: String?
        @Named("displayFormat")
        public var displayFormat: String?
        public var email: String?
        @Named("frameAncestors")
        public var frameAncestors: [String]?
        @Named("messageOrigins")
        public var messageOrigins: [String]?
        @Named("pingFrequency")
        public var pingFrequency: String?
        @Named("pingUrl")
        public var pingUrl: String?
        @Named("recipientId")
        public var recipientId: String?
        @Named("returnUrl")
        public var returnUrl: String?
        @Named("securityDomain")
        public var securityDomain: String?
        @Named("userId")
        public var userId: String?
        @Named("userName")
        public var userName: String?
        @Named("xFrameOptions")
        public var xFrameOptions: String?
        @Named("xFrameOptionsAllowFromUrl")
        public var xFrameOptionsAllowFromUrl: String?

        public init(
            assertionId: String? = nil,
            authenticationInstant: String? = nil,
            authenticationMethod: String? = nil,
            clientUrls: Docusign.Esignature.RecipientTokenClientURLs? = nil,
            clientUserId: String? = nil,
            displayFormat: String? = nil,
            email: String? = nil,
            frameAncestors: [String]? = nil,
            messageOrigins: [String]? = nil,
            pingFrequency: String? = nil,
            pingUrl: String? = nil,
            recipientId: String? = nil,
            returnUrl: String? = nil,
            securityDomain: String? = nil,
            userId: String? = nil,
            userName: String? = nil,
            xFrameOptions: String? = nil,
            xFrameOptionsAllowFromUrl: String? = nil
        ) {
            self.assertionId = assertionId
            self.authenticationInstant = authenticationInstant
            self.authenticationMethod = authenticationMethod
            self.clientUrls = clientUrls
            self.clientUserId = clientUserId
            self.displayFormat = displayFormat
            self.email = email
            self.frameAncestors = frameAncestors
            self.messageOrigins = messageOrigins
            self.pingFrequency = pingFrequency
            self.pingUrl = pingUrl
            self.recipientId = recipientId
            self.returnUrl = returnUrl
            self.securityDomain = securityDomain
            self.userId = userId
            self.userName = userName
            self.xFrameOptions = xFrameOptions
            self.xFrameOptionsAllowFromUrl = xFrameOptionsAllowFromUrl
        }
    }
}
