public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account {
    public struct CaptiveRecipients: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var captiveRecipients: Docusign.Esignature.Path.Account.CaptiveRecipients { .init(contract: contract, accountId: accountId) }
}
