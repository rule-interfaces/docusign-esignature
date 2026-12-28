public import Docusign_Esignature_Types
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension DocusignEsignatureContracts1.Accounts.Envelopes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TabsBlob: TabsBlob.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure)
            func update(accountId: String, envelopeId: String) async throws(Docusign.Esignature.Failure)
        }
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob: HTTP.Interface {}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "tabs_blob"
    }
}

extension DocusignEsignatureContracts1.Accounts.Envelopes.TabsBlob.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("restapi/v2.1/accounts/{}/envelopes/transfer_rules/{}")
        "restapi/v2.1/accounts"
        \.accountId
        "envelopes"
        \.envelopeId
        "tabs_blob"
    }
}
