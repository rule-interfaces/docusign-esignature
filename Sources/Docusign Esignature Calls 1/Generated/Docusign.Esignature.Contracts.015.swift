public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path {
    public struct ServiceInformation: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path {
    public var serviceInformation: Docusign.Esignature.Path.ServiceInformation { .init(contract: contract) }
}

extension Docusign.Esignature.Path.ServiceInformation {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ServiceInformation { try await self.contract.serviceInformation.get() }
}
