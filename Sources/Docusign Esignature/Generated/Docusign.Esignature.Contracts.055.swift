public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Signature: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let signatureId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func signature(_ signatureId: String) -> Docusign.Esignature.Path.Account.Signature { .init(contract: contract, accountId: accountId, signatureId: signatureId) }
}

extension Docusign.Esignature.Path.Account.Signature {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature {
        try await self.contract.accounts.signatures.get(accountId: self.accountId, signatureId: self.signatureId)
    }

    public func update(
        closeExistingSignature: String? = nil,
        dateStampProperties: Docusign.Esignature.DateStampProperties? = nil,
        disallowUserResizeStamp: String? = nil,
        externalId: String? = nil,
        imageType: String? = nil,
        isDefault: String? = nil,
        nrdsId: String? = nil,
        nrdsLastName: String? = nil,
        phoneticName: String? = nil,
        signatureFont: String? = nil,
        signatureGroups: [Docusign.Esignature.SignatureGroupDef]? = nil,
        signatureId: String? = nil,
        signatureInitials: String? = nil,
        signatureName: String? = nil,
        signatureType: String? = nil,
        signatureUsers: [Docusign.Esignature.SignatureUserDef]? = nil,
        stampFormat: String? = nil,
        stampSizeMm: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountSignature {
        try await self.contract.accounts.signatures.update(
            accountId: self.accountId,
            signatureId: self.signatureId,
            DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery2(closeExistingSignature: closeExistingSignature),
            DocusignEsignatureContracts2.Accounts.Signatures.Request.UpdateAccountIdSignatureIdQuery(
                dateStampProperties: dateStampProperties,
                disallowUserResizeStamp: disallowUserResizeStamp,
                externalId: externalId,
                imageType: imageType,
                isDefault: isDefault,
                nrdsId: nrdsId,
                nrdsLastName: nrdsLastName,
                phoneticName: phoneticName,
                signatureFont: signatureFont,
                signatureGroups: signatureGroups,
                signatureId: signatureId,
                signatureInitials: signatureInitials,
                signatureName: signatureName,
                signatureType: signatureType,
                signatureUsers: signatureUsers,
                stampFormat: stampFormat,
                stampSizeMm: stampSizeMm
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.signatures.delete(accountId: self.accountId, signatureId: self.signatureId) }
}
