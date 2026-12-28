import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Accounts {
    public struct Provisioning: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path.Accounts {
    public var provisioning: Docusign.Esignature.Path.Accounts.Provisioning { .init(contract: contract) }
}

extension Docusign.Esignature.Path.Accounts.Provisioning {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ProvisioningInformation { try await self.contract.accounts.provisioning.get() }
}
