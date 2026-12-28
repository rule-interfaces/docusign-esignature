public import Docusign_Esignature_Types

extension Docusign.Esignature.Path {
    public struct BillingPlans: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path {
    public var billingPlans: Docusign.Esignature.Path.BillingPlans { .init(contract: contract) }
}

extension Docusign.Esignature.Path.BillingPlans {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BillingPlansResponse { try await self.contract.billingPlans.list() }
}
