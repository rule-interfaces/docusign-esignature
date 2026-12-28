public import Byte
public import Docusign_Esignature_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DocusignEsignatureContracts3.Accounts.Users.Profile {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Image: Image.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, userId: String, _ query: DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Request.GetQuery) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(accountId: String, userId: String) async throws(Docusign.Esignature.Failure)
            func delete(accountId: String, userId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Image: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "profile/image"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/gif"))
        HTTP.Query.form(DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "gif"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "profile/image"
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "users"
        \.userId
        "profile/image"
    }
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Image {
    public enum Request {}
}

extension DocusignEsignatureContracts3.Accounts.Users.Profile.Image.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var encoding: String?

        public init(encoding: String? = nil) {
            self.encoding = encoding
        }
    }
}
