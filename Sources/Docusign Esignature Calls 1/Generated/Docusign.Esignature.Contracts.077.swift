import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Settings {
    public struct BccEmailArchives: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Settings {
    public var bccEmailArchives: Docusign.Esignature.Path.Account.Settings.BccEmailArchives { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Settings.BccEmailArchives {
    public func list(count: String? = nil, startPosition: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BccEmailArchiveList {
        try await self.contract.accounts.settings.bccEmailArchives.list(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.ListQuery(count: count, startPosition: startPosition)
        )
    }

    public func create(
        accountId: String? = nil,
        bccEmailArchiveId: String? = nil,
        created: String? = nil,
        createdBy: Docusign.Esignature.UserInfo? = nil,
        email: String? = nil,
        emailNotificationId: String? = nil,
        modified: String? = nil,
        modifiedBy: Docusign.Esignature.UserInfo? = nil,
        status: String? = nil,
        uri: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.BccEmailArchive {
        try await self.contract.accounts.settings.bccEmailArchives.create(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Settings.BccEmailArchives.Request.Create(
                accountId: accountId,
                bccEmailArchiveId: bccEmailArchiveId,
                created: created,
                createdBy: createdBy,
                email: email,
                emailNotificationId: emailNotificationId,
                modified: modified,
                modifiedBy: modifiedBy,
                status: status,
                uri: uri
            )
        )
    }
}
