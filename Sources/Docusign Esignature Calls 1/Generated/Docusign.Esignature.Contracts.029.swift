public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Diagnostics {
    public struct RequestLog: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let requestLogId: String
    }
}

extension Docusign.Esignature.Path.Diagnostics {
    public func requestLog(_ requestLogId: String) -> Docusign.Esignature.Path.Diagnostics.RequestLog { .init(contract: contract, requestLogId: requestLogId) }
}

extension Docusign.Esignature.Path.Diagnostics.RequestLog {
    public func get() async throws(Docusign.Esignature.Failure) -> String { try await self.contract.diagnostics.requestLogs.get(requestLogId: self.requestLogId) }
}
