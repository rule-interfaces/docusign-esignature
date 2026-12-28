public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2

extension Docusign.Esignature.Path.CurrentUser.Notary {
    public struct Jurisdictions: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path.CurrentUser.Notary {
    public var jurisdictions: Docusign.Esignature.Path.CurrentUser.Notary.Jurisdictions { .init(contract: contract) }
}

extension Docusign.Esignature.Path.CurrentUser.Notary.Jurisdictions {
    public func list() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdictionList { try await self.contract.currentUser.notary.jurisdictions.list() }

    public func create(
        commissionExpiration: String? = nil,
        commissionId: String? = nil,
        county: String? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        jurisdiction: Docusign.Esignature.Jurisdiction? = nil,
        registeredName: String? = nil,
        sealType: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdiction {
        try await self.contract.currentUser.notary.jurisdictions.create(
            DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request.Create(
                commissionExpiration: commissionExpiration,
                commissionId: commissionId,
                county: county,
                errorDetails: errorDetails,
                jurisdiction: jurisdiction,
                registeredName: registeredName,
                sealType: sealType
            )
        )
    }
}
