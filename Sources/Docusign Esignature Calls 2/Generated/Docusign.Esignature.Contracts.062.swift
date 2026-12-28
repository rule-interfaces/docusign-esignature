public import Byte
public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct SignatureImage: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let signatureId: String
        package let imageType: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func signatureImage(_ signatureId: String, _ imageType: String) -> Docusign.Esignature.Path.Account.SignatureImage {
        .init(contract: contract, accountId: accountId, signatureId: signatureId, imageType: imageType)
    }
}

extension Docusign.Esignature.Path.Account.SignatureImage {
    public func get(includeChrome: String? = nil) async throws(Docusign.Esignature.Failure) -> [Byte] {
        try await self.contract.accounts.signatures.get(
            accountId: self.accountId,
            signatureId: self.signatureId,
            imageType: self.imageType,
            DocusignEsignatureContracts2.Accounts.Signatures.Request.GetAccountIdSignatureIdImageTypeQuery(includeChrome: includeChrome)
        )
    }

    public func update(transparentPng: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature {
        try await self.contract.accounts.signatures.update(
            accountId: self.accountId,
            signatureId: self.signatureId,
            imageType: self.imageType,
            DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdImageTypeQuery(transparentPng: transparentPng)
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature {
        try await self.contract.accounts.signatures.delete(accountId: self.accountId, signatureId: self.signatureId, imageType: self.imageType)
    }
}
