import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.Account.Connect.Envelopes.Publish {
    public struct Historical: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.Connect.Envelopes.Publish {
    public var historical: Docusign.Esignature.Path.Account.Connect.Envelopes.Publish.Historical { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Connect.Envelopes.Publish.Historical {
    public func create(
        config: Docusign.Esignature.ConnectCustomConfiguration? = nil,
        envelopes: [String]? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.EnvelopePublishTransaction {
        try await self.contract.accounts.connect.envelopes.publish.historical.create(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.Connect.Envelopes.Publish.Historical.Request.Create(config: config, envelopes: envelopes)
        )
    }
}
