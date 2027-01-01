public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.User {
    public struct Signature: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let userId: String
        package let signatureId: String
    }
}

extension Docusign.Esignature.Path.Account.User {
    public func signature(_ signatureId: String) -> Docusign.Esignature.Path.Account.User.Signature { .init(contract: contract, accountId: accountId, userId: userId, signatureId: signatureId) }
}

extension Docusign.Esignature.Path.Account.User.Signature {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature {
        try await self.contract.accounts.users.signatures.get(accountId: self.accountId, userId: self.userId, signatureId: self.signatureId)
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
        signatureId: String? = nil,
        signatureInitials: String? = nil,
        signatureName: String? = nil,
        signatureType: String? = nil,
        stampFormat: String? = nil,
        stampSizeMm: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserSignature {
        try await self.contract.accounts.users.signatures.update(
            accountId: self.accountId,
            userId: self.userId,
            signatureId: self.signatureId,
            DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery2(closeExistingSignature: closeExistingSignature),
            DocusignEsignatureContracts3.Accounts.Users.Signatures.Request.UpdateAccountIdUserIdSignatureIdQuery(
                dateStampProperties: dateStampProperties,
                disallowUserResizeStamp: disallowUserResizeStamp,
                externalId: externalId,
                imageType: imageType,
                isDefault: isDefault,
                nrdsId: nrdsId,
                nrdsLastName: nrdsLastName,
                phoneticName: phoneticName,
                signatureFont: signatureFont,
                signatureId: signatureId,
                signatureInitials: signatureInitials,
                signatureName: signatureName,
                signatureType: signatureType,
                stampFormat: stampFormat,
                stampSizeMm: stampSizeMm
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.users.signatures.delete(accountId: self.accountId, userId: self.userId, signatureId: self.signatureId)
    }
}
