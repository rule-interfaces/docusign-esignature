public import Docusign_Esignature_Types

extension Docusign.Esignature {
    public struct Path: Sendable {
        package let contract: DocusignEsignatureContracts.API

        public init(_ api: DocusignEsignatureContracts.API) { contract = api }
    }
}
