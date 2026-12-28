import Docusign_Esignature_Contracts_3
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct Watermark: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account {
    public var watermark: Docusign.Esignature.Path.Account.Watermark { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.Watermark {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Watermark { try await self.contract.accounts.watermark.get(accountId: self.accountId) }

    public func update(
        displayAngle: String? = nil,
        enabled: String? = nil,
        font: String? = nil,
        fontColor: String? = nil,
        fontSize: String? = nil,
        id: String? = nil,
        imageBase64: String? = nil,
        transparency: String? = nil,
        watermarkText: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.Watermark {
        try await self.contract.accounts.watermark.update(
            accountId: self.accountId,
            DocusignEsignatureContracts3.Accounts.Watermark.Request.Update(
                displayAngle: displayAngle,
                enabled: enabled,
                font: font,
                fontColor: fontColor,
                fontSize: fontSize,
                id: id,
                imageBase64: imageBase64,
                transparency: transparency,
                watermarkText: watermarkText
            )
        )
    }
}
