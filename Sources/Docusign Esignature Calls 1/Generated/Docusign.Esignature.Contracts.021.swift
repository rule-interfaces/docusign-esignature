public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.CurrentUser {
    public struct Notary: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path.CurrentUser {
    public var notary: Docusign.Esignature.Path.CurrentUser.Notary { .init(contract: contract) }
}

extension Docusign.Esignature.Path.CurrentUser.Notary {
    public func get(includeJurisdictions: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NotaryResult {
        try await self.contract.currentUser.notary.get(DocusignEsignatureContracts.API.CurrentUser.Notary.Request.GetQuery(includeJurisdictions: includeJurisdictions))
    }

    public func create(
        createdDate: String? = nil,
        enabled: String? = nil,
        searchable: String? = nil,
        userInfo: Docusign.Esignature.UserInformation? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notary {
        try await self.contract.currentUser.notary.create(
            DocusignEsignatureContracts.API.CurrentUser.Notary.Request.Create(createdDate: createdDate, enabled: enabled, searchable: searchable, userInfo: userInfo)
        )
    }

    public func update(
        createdDate: String? = nil,
        enabled: String? = nil,
        searchable: String? = nil,
        userInfo: Docusign.Esignature.UserInformation? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Notary {
        try await self.contract.currentUser.notary.update(
            DocusignEsignatureContracts.API.CurrentUser.Notary.Request.Update(createdDate: createdDate, enabled: enabled, searchable: searchable, userInfo: userInfo)
        )
    }
}
