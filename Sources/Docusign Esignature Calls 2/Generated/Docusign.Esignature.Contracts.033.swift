public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public struct Fields: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let envelopeId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Envelope.Document {
    public var fields: Docusign.Esignature.Path.Account.Envelope.Document.Fields { .init(contract: contract, accountId: accountId, envelopeId: envelopeId, documentId: documentId) }
}

extension Docusign.Esignature.Path.Account.Envelope.Document.Fields {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields {
        try await self.contract.accounts.envelopes.documents.fields.list(accountId: self.accountId, envelopeId: self.envelopeId, documentId: self.documentId)
    }

    public func create(documentFields: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields {
        try await self.contract.accounts.envelopes.documents.fields.create(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Create(documentFields: documentFields)
        )
    }

    public func update(documentFields: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields {
        try await self.contract.accounts.envelopes.documents.fields.update(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Update(documentFields: documentFields)
        )
    }

    public func delete(documentFields: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopeDocumentFields {
        try await self.contract.accounts.envelopes.documents.fields.delete(
            accountId: self.accountId,
            envelopeId: self.envelopeId,
            documentId: self.documentId,
            DocusignEsignatureContracts1.Accounts.Envelopes.Documents.Fields.Request.Delete(documentFields: documentFields)
        )
    }
}
