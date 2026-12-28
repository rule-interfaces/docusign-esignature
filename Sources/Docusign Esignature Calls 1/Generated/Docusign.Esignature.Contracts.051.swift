import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account.Connect {
    public struct Oauth: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect {
    public var oauth: Docusign.Esignature.Path.Account.Connect.Oauth { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Connect.Oauth {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectOAuthConfig { try await self.contract.accounts.connect.oauth.get(accountId: self.accountId) }

    public func create(
        authorizationServerUrl: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        customParameters: [String: String]? = nil,
        scope: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectOAuthConfig {
        try await self.contract.accounts.connect.oauth.create(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request.Create(
                authorizationServerUrl: authorizationServerUrl,
                clientId: clientId,
                clientSecret: clientSecret,
                customParameters: customParameters,
                scope: scope
            )
        )
    }

    public func update(
        authorizationServerUrl: String? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        customParameters: [String: String]? = nil,
        scope: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConnectOAuthConfig {
        try await self.contract.accounts.connect.oauth.update(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Connect.Oauth.Request.Update(
                authorizationServerUrl: authorizationServerUrl,
                clientId: clientId,
                clientSecret: clientSecret,
                customParameters: customParameters,
                scope: scope
            )
        )
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.accounts.connect.oauth.delete(accountId: self.accountId) }
}
