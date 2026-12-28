public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Brand {
    public struct Logos: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let brandId: String
    }
}

extension Docusign.Esignature.Path.Account.Brand {
    public var logos: Docusign.Esignature.Path.Account.Brand.Logos { .init(contract: contract, accountId: accountId, brandId: brandId) }
}
