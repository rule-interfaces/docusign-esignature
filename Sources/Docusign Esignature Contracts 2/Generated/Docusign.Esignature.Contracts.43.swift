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

extension DocusignEsignatureContracts2.Accounts.Templates.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecipientPreview: RecipientPreview.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                templateId: String,
                _ request: DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview.Request.Create
            ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ViewUrl
        }
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview: HTTP.Interface {}

extension DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "templates"
        \.templateId
        "views/recipient_preview"
        HTTP.Body.json(DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview.Request.Create.self)
    }
}

extension DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview {
    public enum Request {}
}

extension DocusignEsignatureContracts2.Accounts.Templates.Views.RecipientPreview.Request {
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
        @Named("xFrameOptions")
        public var xFrameOptions: String?
        @Named("xFrameOptionsAllowFromUrl")
        public var xFrameOptionsAllowFromUrl: String?

        public init(
            assertionId: String? = nil,
            authenticationInstant: String? = nil,
            authenticationMethod: String? = nil,
            clientUrls: Docusign.Esignature.RecipientTokenClientURLs? = nil,
            pingFrequency: String? = nil,
            pingUrl: String? = nil,
            recipientId: String? = nil,
            returnUrl: String? = nil,
            securityDomain: String? = nil,
            xFrameOptions: String? = nil,
            xFrameOptionsAllowFromUrl: String? = nil
        ) {
            self.assertionId = assertionId
            self.authenticationInstant = authenticationInstant
            self.authenticationMethod = authenticationMethod
            self.clientUrls = clientUrls
            self.pingFrequency = pingFrequency
            self.pingUrl = pingUrl
            self.recipientId = recipientId
            self.returnUrl = returnUrl
            self.securityDomain = securityDomain
            self.xFrameOptions = xFrameOptions
            self.xFrameOptionsAllowFromUrl = xFrameOptionsAllowFromUrl
        }
    }
}
