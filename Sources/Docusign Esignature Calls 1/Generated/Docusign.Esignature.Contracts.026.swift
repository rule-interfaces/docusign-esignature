public import Docusign_Esignature_Types

extension Docusign.Esignature.Path {
    public struct Diagnostics: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path {
    public var diagnostics: Docusign.Esignature.Path.Diagnostics { .init(contract: contract) }
}
