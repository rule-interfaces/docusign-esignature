import Docusign_Esignature_Contracts_1
import Docusign_Esignature_Contracts_2
import Docusign_Esignature_Contracts_3
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var serviceInformation: DocusignEsignatureContracts.API.ServiceInformation { get }
            var resources: DocusignEsignatureContracts.API.Resources { get }
            var accounts: DocusignEsignatureContracts.API.Accounts { get }
            var billingPlans: DocusignEsignatureContracts.API.BillingPlans { get }
            var currentUser: DocusignEsignatureContracts.API.CurrentUser { get }
            var diagnostics: DocusignEsignatureContracts.API.Diagnostics { get }
        }
    }
}

extension DocusignEsignatureContracts.API: HTTP.Interface {}
