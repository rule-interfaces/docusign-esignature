public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.CurrentUser.Notary {
    public struct Jurisdiction: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let jurisdictionId: String
    }
}

extension Docusign.Esignature.Path.CurrentUser.Notary {
    public func jurisdiction(_ jurisdictionId: String) -> Docusign.Esignature.Path.CurrentUser.Notary.Jurisdiction { .init(contract: contract, jurisdictionId: jurisdictionId) }
}

extension Docusign.Esignature.Path.CurrentUser.Notary.Jurisdiction {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdiction {
        try await self.contract.currentUser.notary.jurisdictions.get(jurisdictionId: self.jurisdictionId)
    }

    public func update(
        commissionExpiration: String? = nil,
        commissionId: String? = nil,
        county: String? = nil,
        errorDetails: Docusign.Esignature.ErrorDetails? = nil,
        jurisdiction: Docusign.Esignature.Jurisdiction? = nil,
        registeredName: String? = nil,
        sealType: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryJurisdiction {
        try await self.contract.currentUser.notary.jurisdictions.update(
            jurisdictionId: self.jurisdictionId,
            DocusignEsignatureContracts.API.CurrentUser.Notary.Jurisdictions.Request.Update(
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

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.currentUser.notary.jurisdictions.delete(jurisdictionId: self.jurisdictionId) }
}
