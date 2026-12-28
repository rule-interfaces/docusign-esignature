public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path {
    public struct Resources: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path {
    public var resources: Docusign.Esignature.Path.Resources { .init(contract: contract) }
}

extension Docusign.Esignature.Path.Resources {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ResourceInformation { try await self.contract.resources.get() }
}
