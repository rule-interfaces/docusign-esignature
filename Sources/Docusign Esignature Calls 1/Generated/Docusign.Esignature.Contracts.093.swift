import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path.Account {
    public struct Users: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var users: Docusign.Esignature.Path.Account.Users { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Users {
    public func list(
        additionalInfo: String? = nil,
        alternateAdminsOnly: String? = nil,
        count: String? = nil,
        domainUsersOnly: String? = nil,
        email: String? = nil,
        emailSubstring: String? = nil,
        groupId: String? = nil,
        includeLicense: String? = nil,
        includeUsersettingsForCsv: String? = nil,
        loginStatus: String? = nil,
        notGroupId: String? = nil,
        startPosition: String? = nil,
        status: String? = nil,
        userNameSubstring: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformationList {
        try await self.contract.accounts.users.list(
            accountId: self.accountId,
            DocusignEsignatureContracts3.Accounts.Users.Request.ListQuery(
                additionalInfo: additionalInfo,
                alternateAdminsOnly: alternateAdminsOnly,
                count: count,
                domainUsersOnly: domainUsersOnly,
                email: email,
                emailSubstring: emailSubstring,
                groupId: groupId,
                includeLicense: includeLicense,
                includeUsersettingsForCsv: includeUsersettingsForCsv,
                loginStatus: loginStatus,
                notGroupId: notGroupId,
                startPosition: startPosition,
                status: status,
                userNameSubstring: userNameSubstring
            )
        )
    }

    public func create(newUsers: [Docusign.Esignature.UserInformation]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NewUsersSummary {
        try await self.contract.accounts.users.create(accountId: self.accountId, DocusignEsignatureContracts3.Accounts.Users.Request.Create(newUsers: newUsers))
    }

    public func update(
        allowAllLanguages: String? = nil,
        endPosition: String? = nil,
        nextUri: String? = nil,
        previousUri: String? = nil,
        resultSetSize: String? = nil,
        startPosition: String? = nil,
        totalSetSize: String? = nil,
        users: [Docusign.Esignature.UserInformation]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UserInformationList {
        try await self.contract.accounts.users.update(
            accountId: self.accountId,
            DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdQuery2(allowAllLanguages: allowAllLanguages),
            DocusignEsignatureContracts3.Accounts.Users.Request.UpdateAccountIdQuery(
                endPosition: endPosition,
                nextUri: nextUri,
                previousUri: previousUri,
                resultSetSize: resultSetSize,
                startPosition: startPosition,
                totalSetSize: totalSetSize,
                users: users
            )
        )
    }

    public func delete(delete: String? = nil, users: [Docusign.Esignature.UserInfo]? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.UsersResponse {
        try await self.contract.accounts.users.delete(
            accountId: self.accountId,
            DocusignEsignatureContracts3.Accounts.Users.Request.DeleteQuery(delete: delete),
            DocusignEsignatureContracts3.Accounts.Users.Request.Delete(users: users)
        )
    }
}
