public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Diagnostics {
    public struct RequestLogs: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path.Diagnostics {
    public var requestLogs: Docusign.Esignature.Path.Diagnostics.RequestLogs { .init(contract: contract) }
}

extension Docusign.Esignature.Path.Diagnostics.RequestLogs {
    public func list(encoding: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ApiRequestLogsResult {
        try await self.contract.diagnostics.requestLogs.list(DocusignEsignatureContracts.API.Diagnostics.RequestLogs.Request.ListQuery(encoding: encoding))
    }

    public func delete() async throws(Docusign.Esignature.Failure) { try await self.contract.diagnostics.requestLogs.delete() }
}
