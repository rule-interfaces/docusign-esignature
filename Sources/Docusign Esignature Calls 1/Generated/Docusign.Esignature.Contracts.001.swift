public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ServiceInformation: ServiceInformation.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ServiceInformation
        }
    }
}

extension DocusignEsignatureContracts.API.ServiceInformation: HTTP.Interface {}

extension DocusignEsignatureContracts.API.ServiceInformation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/service_information"
    }
}
