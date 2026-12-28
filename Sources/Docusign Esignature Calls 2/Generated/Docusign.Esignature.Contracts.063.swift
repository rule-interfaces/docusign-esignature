public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct SigningGroup: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let signingGroupId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func signingGroup(_ signingGroupId: String) -> Docusign.Esignature.Path.Account.SigningGroup { .init(contract: contract, accountId: accountId, signingGroupId: signingGroupId) }
}

extension Docusign.Esignature.Path.Account.SigningGroup {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroup {
        try await self.contract.accounts.signingGroups.get(accountId: self.accountId, signingGroupId: self.signingGroupId)
    }

    public func update(
        created: String? = nil,
        createdBy: String? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        groupEmail: String? = nil,
        groupName: String? = nil,
        groupType: String? = nil,
        modified: String? = nil,
        modifiedBy: String? = nil,
        signingGroupId: String? = nil,
        users: [Docusign.Esignature.SigningGroupUser]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.SigningGroup {
        try await self.contract.accounts.signingGroups.update(
            accountId: self.accountId,
            signingGroupId: self.signingGroupId,
            DocusignEsignatureContracts2.Accounts.SigningGroups.Request.UpdateAccountIdSigningGroupId(
                created: created,
                createdBy: createdBy,
                errorDetails: errorDetails,
                groupEmail: groupEmail,
                groupName: groupName,
                groupType: groupType,
                modified: modified,
                modifiedBy: modifiedBy,
                signingGroupId: signingGroupId,
                users: users
            )
        )
    }
}
