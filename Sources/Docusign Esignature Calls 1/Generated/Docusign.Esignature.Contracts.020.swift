public import Docusign_Esignature_Types

extension Docusign.Esignature.Path {
    public struct CurrentUser: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path {
    public var currentUser: Docusign.Esignature.Path.CurrentUser { .init(contract: contract) }
}
