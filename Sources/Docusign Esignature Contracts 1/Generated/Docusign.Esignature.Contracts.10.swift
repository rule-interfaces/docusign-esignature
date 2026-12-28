public import Byte
public import Docusign_Esignature_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface

extension DocusignEsignatureContracts1.Accounts.Brands {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logos: Logos.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, brandId: String, logoType: String) async throws(Docusign.Esignature.Failure) -> [Byte]
            func update(accountId: String, brandId: String, logoType: String, _ request: [Byte]) async throws(Docusign.Esignature.Failure)
            func delete(accountId: String, brandId: String, logoType: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Logos: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Brands.Logos.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        "logos"
        \.logoType
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "image/png"))
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Docusign.Esignature.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "image", subtype: "png"), or: Docusign.Esignature.Failure.refusal)
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Logos.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        "logos"
        \.logoType
        HTTP.Body.Coded(HTTP.Body.Octets(type: "image", subtype: "png"))
    }
}

extension DocusignEsignatureContracts1.Accounts.Brands.Logos.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "brands"
        \.brandId
        "logos"
        \.logoType
    }
}
