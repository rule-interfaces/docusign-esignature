import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Settings {
    public struct EnoteConfiguration: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Settings {
    public var enoteConfiguration: Docusign.Esignature.Path.Account.Settings.EnoteConfiguration { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Settings.EnoteConfiguration {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ENoteConfiguration {
        try await self.contract.accounts.settings.enoteConfiguration.get(accountId: self.accountId)
    }

    public func update(
        apiKey: String? = nil,
        connectConfigured: String? = nil,
        eNoteConfigured: String? = nil,
        organization: String? = nil,
        password: String? = nil,
        userName: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ENoteConfiguration {
        try await self.contract.accounts.settings.enoteConfiguration.update(
            accountId: self.accountId,
            DocusignEsignatureContracts2.Accounts.Settings.EnoteConfiguration.Request.Update(
                apiKey: apiKey,
                connectConfigured: connectConfigured,
                eNoteConfigured: eNoteConfigured,
                organization: organization,
                password: password,
                userName: userName
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.settings.enoteConfiguration.delete(accountId: self.accountId) }
}
