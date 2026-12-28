public import Docusign_Esignature_Types
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import Docusign_Esignature_Types_3

extension Docusign.Esignature.Path {
    public struct Accounts: Sendable {
        package let contract: DocusignEsignatureContracts.API
    }
}

extension Docusign.Esignature.Path {
    public var accounts: Docusign.Esignature.Path.Accounts { .init(contract: contract) }
}

extension Docusign.Esignature.Path.Accounts {
    public func create(
        accountName: String? = nil,
        accountSettings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountSettingsInformation>? = nil,
        addressInformation: Docusign.Esignature.AccountAddress? = nil,
        creditCardInformation: Docusign.Esignature.CreditCardInformation? = nil,
        directDebitProcessorInformation: Docusign.Esignature.DirectDebitProcessorInformation? = nil,
        distributorCode: String? = nil,
        distributorPassword: String? = nil,
        enablePreAuth: String? = nil,
        envelopePartitionId: String? = nil,
        initialUser: Docusign.Esignature.UserInformation? = nil,
        paymentMethod: String? = nil,
        paymentProcessor: String? = nil,
        paymentProcessorInformation: Docusign.Esignature.PaymentProcessorInformation? = nil,
        planInformation: Docusign.Esignature.PlanInformation? = nil,
        processPayment: String? = nil,
        referralInformation: Docusign.Esignature.ReferralInformation? = nil,
        socialAccountInformation: Docusign.Esignature.SocialAccountInformation? = nil,
        taxExemptId: String? = nil
    ) async throws(Docusign.Esignature.Failure) -> Docusign.Esignature.NewAccountSummary {
        try await self.contract.accounts.create(
            DocusignEsignatureContracts.API.Accounts.Request.Create(
                accountName: accountName,
                accountSettings: accountSettings,
                addressInformation: addressInformation,
                creditCardInformation: creditCardInformation,
                directDebitProcessorInformation: directDebitProcessorInformation,
                distributorCode: distributorCode,
                distributorPassword: distributorPassword,
                enablePreAuth: enablePreAuth,
                envelopePartitionId: envelopePartitionId,
                initialUser: initialUser,
                paymentMethod: paymentMethod,
                paymentProcessor: paymentProcessor,
                paymentProcessorInformation: paymentProcessorInformation,
                planInformation: planInformation,
                processPayment: processPayment,
                referralInformation: referralInformation,
                socialAccountInformation: socialAccountInformation,
                taxExemptId: taxExemptId
            )
        )
    }
}
