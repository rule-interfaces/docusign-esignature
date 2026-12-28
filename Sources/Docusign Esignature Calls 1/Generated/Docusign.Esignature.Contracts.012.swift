public import HTTP
public import HTTP_Router_Interface
public import Interface

extension DocusignEsignatureContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Diagnostics: Diagnostics.Interface, Sendable {
        public protocol Interface {
            var requestLogs: DocusignEsignatureContracts.API.Diagnostics.RequestLogs { get }
            var settings: DocusignEsignatureContracts.API.Diagnostics.Settings { get }
        }
    }
}

extension DocusignEsignatureContracts.API.Diagnostics: HTTP.Interface {}
