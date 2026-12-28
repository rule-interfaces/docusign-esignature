public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension DocusignEsignatureContracts3.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Provisioning: Provisioning.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ProvisioningInformation
        }
    }
}

extension DocusignEsignatureContracts3.Accounts.Provisioning: HTTP.Interface {}

extension DocusignEsignatureContracts3.Accounts.Provisioning.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "restapi/v2.1/accounts/provisioning"
    }
}
