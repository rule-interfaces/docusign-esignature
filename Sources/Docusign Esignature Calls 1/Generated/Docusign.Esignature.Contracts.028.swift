public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Diagnostics {
    public struct Settings: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path.Diagnostics {
    public var settings: Docusign.Esignature.Path.Diagnostics.Settings { .init(contract: contract) }
}

extension Docusign.Esignature.Path.Diagnostics.Settings {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DiagnosticsSettingsInformation { try await self.contract.diagnostics.settings.get() }

    public func update(
        apiRequestLogging: String? = nil,
        apiRequestLogMaxEntries: String? = nil,
        apiRequestLogRemainingEntries: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.DiagnosticsSettingsInformation {
        try await self.contract.diagnostics.settings.update(
            DocusignEsignatureContracts.API.Diagnostics.Settings.Request.Update(
                apiRequestLogging: apiRequestLogging,
                apiRequestLogMaxEntries: apiRequestLogMaxEntries,
                apiRequestLogRemainingEntries: apiRequestLogRemainingEntries
            )
        )
    }
}
