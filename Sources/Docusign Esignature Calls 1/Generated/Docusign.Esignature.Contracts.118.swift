import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1

extension Docusign.Esignature.Path.Account {
    public struct ConsumerDisclosureStep: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
        package let langCode: String
    }
}

extension Docusign.Esignature.Path.Account {
    public func consumerDisclosure(_ langCode: String) -> Docusign.Esignature.Path.Account.ConsumerDisclosureStep { .init(contract: contract, accountId: accountId, langCode: langCode) }
}

extension Docusign.Esignature.Path.Account.ConsumerDisclosureStep {
    public func get() async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.AccountConsumerDisclosures {
        try await self.contract.accounts.consumerDisclosure.get(accountId: self.accountId, langCode: self.langCode)
    }

    public func update(
        includeMetadata: String? = nil,
        accountEsignId: String? = nil,
        allowCdWithdraw: String? = nil,
        allowCdWithdrawMetadata: Docusign.Esignature.SettingsMetadata? = nil,
        changeEmail: String? = nil,
        changeEmailOther: String? = nil,
        companyName: String? = nil,
        companyPhone: String? = nil,
        copyCostPerPage: String? = nil,
        copyFeeCollectionMethod: String? = nil,
        copyRequestEmail: String? = nil,
        custom: String? = nil,
        enableEsign: String? = nil,
        esignAgreement: String? = nil,
        esignText: String? = nil,
        languageCode: String? = nil,
        mustAgreeToEsign: String? = nil,
        pdfId: String? = nil,
        useBrand: String? = nil,
        useConsumerDisclosureWithinAccount: String? = nil,
        useConsumerDisclosureWithinAccountMetadata: Docusign.Esignature.SettingsMetadata? = nil,
        withdrawAddressLine1: String? = nil,
        withdrawAddressLine2: String? = nil,
        withdrawByEmail: String? = nil,
        withdrawByMail: String? = nil,
        withdrawByPhone: String? = nil,
        withdrawCity: String? = nil,
        withdrawConsequences: String? = nil,
        withdrawEmail: String? = nil,
        withdrawOther: String? = nil,
        withdrawPhone: String? = nil,
        withdrawPostalCode: String? = nil,
        withdrawState: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.ConsumerDisclosure {
        try await self.contract.accounts.consumerDisclosure.update(
            accountId: self.accountId,
            langCode: self.langCode,
            DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.UpdateQuery(includeMetadata: includeMetadata),
            DocusignEsignatureContracts1.Accounts.ConsumerDisclosure.Request.Update(
                accountEsignId: accountEsignId,
                allowCdWithdraw: allowCdWithdraw,
                allowCdWithdrawMetadata: allowCdWithdrawMetadata,
                changeEmail: changeEmail,
                changeEmailOther: changeEmailOther,
                companyName: companyName,
                companyPhone: companyPhone,
                copyCostPerPage: copyCostPerPage,
                copyFeeCollectionMethod: copyFeeCollectionMethod,
                copyRequestEmail: copyRequestEmail,
                custom: custom,
                enableEsign: enableEsign,
                esignAgreement: esignAgreement,
                esignText: esignText,
                languageCode: languageCode,
                mustAgreeToEsign: mustAgreeToEsign,
                pdfId: pdfId,
                useBrand: useBrand,
                useConsumerDisclosureWithinAccount: useConsumerDisclosureWithinAccount,
                useConsumerDisclosureWithinAccountMetadata: useConsumerDisclosureWithinAccountMetadata,
                withdrawAddressLine1: withdrawAddressLine1,
                withdrawAddressLine2: withdrawAddressLine2,
                withdrawByEmail: withdrawByEmail,
                withdrawByMail: withdrawByMail,
                withdrawByPhone: withdrawByPhone,
                withdrawCity: withdrawCity,
                withdrawConsequences: withdrawConsequences,
                withdrawEmail: withdrawEmail,
                withdrawOther: withdrawOther,
                withdrawPhone: withdrawPhone,
                withdrawPostalCode: withdrawPostalCode,
                withdrawState: withdrawState
            )
        )
    }
}
