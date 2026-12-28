public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ResourceInformation
        }
    }
}

extension DocusignEsignatureContracts.API.Resources: HTTP.Interface {}

extension DocusignEsignatureContracts.API.Resources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1"
    }
}
