public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope {
    public struct CustomFields: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope {
    public var customFields: Docusign.Esignature.Path.Account.Envelope.CustomFields { .init(contract: contract, accountId: accountId, envelopeId: envelopeId) }
}

extension Docusign.Esignature.Path.Account.Envelope.CustomFields {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.CustomFieldsEnvelope {
        try await self.contract.accounts.envelopes.customFields.get(accountId: self.accountId, envelopeId: self.envelopeId)
    }

    public func create(
        listCustomFields: [Docusign.Esignature.ListCustomField]? = nil,
        textCustomFields: [Docusign.Esignature.TextCustomField]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeCustomFields {
        try await self.contract.accounts.envelopes.customFields.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Create(listCustomFields: listCustomFields, textCustomFields: textCustomFields)
        )
    }

    public func update(
        listCustomFields: [Docusign.Esignature.ListCustomField]? = nil,
        textCustomFields: [Docusign.Esignature.TextCustomField]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeCustomFields {
        try await self.contract.accounts.envelopes.customFields.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Update(listCustomFields: listCustomFields, textCustomFields: textCustomFields)
        )
    }

    public func delete(
        listCustomFields: [Docusign.Esignature.ListCustomField]? = nil,
        textCustomFields: [Docusign.Esignature.TextCustomField]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeCustomFields {
        try await self.contract.accounts.envelopes.customFields.delete(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            DocusignEsignatureContracts1.Accounts.Envelopes.CustomFields.Request.Delete(listCustomFields: listCustomFields, textCustomFields: textCustomFields)
        )
    }
}
