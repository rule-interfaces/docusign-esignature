public import Docusign_Esignature_Calls_1

extension Docusign.Esignature.Path.Account {
    public struct Group: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let groupId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func group(_ groupId: String) -> Docusign.Esignature.Path.Account.Group { .init(contract: contract, accountId: accountId, groupId: groupId) }
}
