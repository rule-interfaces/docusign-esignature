public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Template.Document {
    public struct Fields: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let templateId: String
        package let documentId: String
    }
}

extension Docusign.Esignature.Path.Account.Template.Document {
    public var fields: Docusign.Esignature.Path.Account.Template.Document.Fields { .init(contract: contract, accountId: accountId, templateId: templateId, documentId: documentId) }
}

extension Docusign.Esignature.Path.Account.Template.Document.Fields {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation {
        try await self.contract.accounts.templates.documents.fields.list(accountId: self.accountId, templateId: self.templateId, documentId: self.documentId)
    }

    public func create(documentFields: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation {
        try await self.contract.accounts.templates.documents.fields.create(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Create(documentFields: documentFields)
        )
    }

    public func update(documentFields: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation {
        try await self.contract.accounts.templates.documents.fields.update(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Update(documentFields: documentFields)
        )
    }

    public func delete(documentFields: [Docusign.Esignature.NameValue]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DocumentFieldsInformation {
        try await self.contract.accounts.templates.documents.fields.delete(
            accountId: self.accountId,
            templateId: self.templateId,
            documentId: self.documentId,
            DocusignEsignatureContracts2.Accounts.Templates.Documents.Fields.Request.Delete(documentFields: documentFields)
        )
    }
}
