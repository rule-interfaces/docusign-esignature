public import Docusign_Esignature_Calls_1
import Docusign_Esignature_Contracts_2
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.Powerform {
    public struct FormData: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let powerFormId: String
    }
}

extension Docusign.Esignature.Path.Account.Powerform {
    public var formData: Docusign.Esignature.Path.Account.Powerform.FormData { .init(contract: contract, accountId: accountId, powerFormId: powerFormId) }
}

extension Docusign.Esignature.Path.Account.Powerform.FormData {
    public func list(dataLayout: String? = nil, fromDate: String? = nil, toDate: String? = nil) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.PowerFormsFormDataResponse {
        try await self.contract.accounts.powerforms.formData.list(
            accountId: self.accountId,
            powerFormId: self.powerFormId,
            DocusignEsignatureContracts2.Accounts.Powerforms.FormData.Request.ListQuery(dataLayout: dataLayout, fromDate: fromDate, toDate: toDate)
        )
    }
}
