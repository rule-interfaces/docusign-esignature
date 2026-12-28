public import Docusign_Esignature_Types
public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DocusignEsignatureContracts1.Accounts.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Docusign.Esignature.Failure)
            func create(accountId: String) async throws(Docusign.Esignature.Failure)
            func delete(accountId: String, keyId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Secret: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Connect.Secret.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "connect/secret"
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Secret.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "restapi/v2.1/accounts"
        \.accountId
        "connect/secret"
    }
}

extension DocusignEsignatureContracts1.Accounts.Connect.Secret.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "restapi/v2.1/accounts"
        \.accountId
        "connect/secret"
        \.keyId
    }
}
