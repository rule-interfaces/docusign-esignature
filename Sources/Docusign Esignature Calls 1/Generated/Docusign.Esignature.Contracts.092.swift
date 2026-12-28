import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct UnsupportedFileTypes: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var unsupportedFileTypes: Docusign.Esignature.Path.Account.UnsupportedFileTypes { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.UnsupportedFileTypes {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.FileTypeList { try await self.contract.accounts.unsupportedFileTypes.list(accountId: self.accountId) }
}
