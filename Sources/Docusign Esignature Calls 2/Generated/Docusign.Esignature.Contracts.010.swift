public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope {
    public struct FormData: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var formData: Docusign.Esignature.Path.Account.Envelope.FormData { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.FormData {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeFormData {
        try await self.contract.accounts.envelopes.formData.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }
}
