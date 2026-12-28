public import Docusign_Esignature_Calls_1
public import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Envelope {
    public struct DocGenFormFields: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var docGenFormFields: Docusign.Esignature.Path.Account.Envelope.DocGenFormFields { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.DocGenFormFields {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocGenFormFieldResponse {
        try await self.contract.accounts.envelopes.docGenFormFields.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func update(
        _ query: DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request.UpdateQuery,
        _ request: DocusignEsignatureContracts1.Accounts.Envelopes.DocGenFormFields.Request.Update
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocGenFormFieldResponse {
        try await self.contract.accounts.envelopes.docGenFormFields.update(accountId: self.accountId, envelopeId: self.envelopeId, query, request)
    }
}
