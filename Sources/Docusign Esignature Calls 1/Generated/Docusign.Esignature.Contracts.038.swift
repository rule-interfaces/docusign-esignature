import Docusign_Esignature_Contracts_1
public import Docusign_Esignature_Types

extension Docusign.Esignature.Path.Account.BillingPlan {
    public struct PurchasedEnvelopes: Sendable {
        package let contract: DocusignEsignatureContracts.API
        package let accountId: String
    }
}

extension Docusign.Esignature.Path.Account.BillingPlan {
    public var purchasedEnvelopes: Docusign.Esignature.Path.Account.BillingPlan.PurchasedEnvelopes { .init(contract: contract, accountId: accountId) }
}

extension Docusign.Esignature.Path.Account.BillingPlan.PurchasedEnvelopes {
    public func update(
        amount: String? = nil,
        appName: String? = nil,
        currencyCode: String? = nil,
        platform: String? = nil,
        productId: String? = nil,
        quantity: String? = nil,
        receiptData: String? = nil,
        storeName: String? = nil,
        transactionId: String? = nil
    ) async throws(Docusign.Esignature.Failure) {
        try await self.contract.accounts.billingPlan.purchasedEnvelopes.update(
            accountId: self.accountId,
            DocusignEsignatureContracts1.Accounts.BillingPlan.PurchasedEnvelopes.Request.Update(
                amount: amount,
                appName: appName,
                currencyCode: currencyCode,
                platform: platform,
                productId: productId,
                quantity: quantity,
                receiptData: receiptData,
                storeName: storeName,
                transactionId: transactionId
            )
        )
    }
}
