import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccountInformation: Hashable, Sendable, JSON.Coded {
        @Named("accountIdGuid")
        public var accountIdGuid: String?
        @Named("accountName")
        public var accountName: String?
        @Named("accountSettings")
        public var accountSettings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountSettingsInformation>?
        @Named("allowTransactionRooms")
        public var allowTransactionRooms: String?
        @Named("billingPeriodDaysRemaining")
        public var billingPeriodDaysRemaining: String?
        @Named("billingPeriodEndDate")
        public var billingPeriodEndDate: String?
        @Named("billingPeriodEnvelopesAllowed")
        public var billingPeriodEnvelopesAllowed: String?
        @Named("billingPeriodEnvelopesSent")
        public var billingPeriodEnvelopesSent: String?
        @Named("billingPeriodStartDate")
        public var billingPeriodStartDate: String?
        @Named("billingProfile")
        public var billingProfile: String?
        public var brands: Docusign.Esignature.AccountBrands?
        @Named("canUpgrade")
        public var canUpgrade: String?
        @Named("connectPermission")
        public var connectPermission: String?
        @Named("createdDate")
        public var createdDate: String?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("currentPlanId")
        public var currentPlanId: String?
        @Named("displayApplianceStartUrl")
        public var displayApplianceStartUrl: String?
        @Named("displayApplianceUrl")
        public var displayApplianceUrl: String?
        @Named("distributorCode")
        public var distributorCode: String?
        @Named("docuSignLandingUrl")
        public var docuSignLandingUrl: String?
        @Named("dssValues")
        public var dssValues: [String: String]?
        @Named("envelopeSendingBlocked")
        public var envelopeSendingBlocked: String?
        @Named("envelopeUnitPrice")
        public var envelopeUnitPrice: String?
        @Named("externalAccountId")
        public var externalAccountId: String?
        @Named("forgottenPasswordQuestionsCount")
        public var forgottenPasswordQuestionsCount: String?
        @Named("freeEnvelopeSendsRemainingForAdvancedDocGen")
        public var freeEnvelopeSendsRemainingForAdvancedDocGen: Int32?
        @Named("isDowngrade")
        public var isDowngrade: String?
        @Named("isFreeToTrialEligible")
        public var isFreeToTrialEligible: String?
        @Named("paymentMethod")
        public var paymentMethod: String?
        @Named("planClassification")
        public var planClassification: String?
        @Named("planEndDate")
        public var planEndDate: String?
        @Named("planName")
        public var planName: String?
        @Named("planStartDate")
        public var planStartDate: String?
        @Named("recipientDomains")
        public var recipientDomains: [Docusign.Esignature.RecipientDomain]?
        @Named("seatsAllowed")
        public var seatsAllowed: String?
        @Named("seatsInUse")
        public var seatsInUse: String?
        @Named("status21CFRPart11")
        public var status21CfrPart11: String?
        @Named("suspensionDate")
        public var suspensionDate: String?
        @Named("suspensionStatus")
        public var suspensionStatus: String?
        @Named("useDisplayAppliance")
        public var useDisplayAppliance: Bool?

        @inline(never)
        public init(
            accountIdGuid: String? = nil,
            accountName: String? = nil,
            accountSettings: Docusign.Esignature.Indirect<Docusign.Esignature.AccountSettingsInformation>? = nil,
            allowTransactionRooms: String? = nil,
            billingPeriodDaysRemaining: String? = nil,
            billingPeriodEndDate: String? = nil,
            billingPeriodEnvelopesAllowed: String? = nil,
            billingPeriodEnvelopesSent: String? = nil,
            billingPeriodStartDate: String? = nil,
            billingProfile: String? = nil,
            brands: Docusign.Esignature.AccountBrands? = nil,
            canUpgrade: String? = nil,
            connectPermission: String? = nil,
            createdDate: String? = nil,
            currencyCode: String? = nil,
            currentPlanId: String? = nil,
            displayApplianceStartUrl: String? = nil,
            displayApplianceUrl: String? = nil,
            distributorCode: String? = nil,
            docuSignLandingUrl: String? = nil,
            dssValues: [String: String]? = nil,
            envelopeSendingBlocked: String? = nil,
            envelopeUnitPrice: String? = nil,
            externalAccountId: String? = nil,
            forgottenPasswordQuestionsCount: String? = nil,
            freeEnvelopeSendsRemainingForAdvancedDocGen: Int32? = nil,
            isDowngrade: String? = nil,
            isFreeToTrialEligible: String? = nil,
            paymentMethod: String? = nil,
            planClassification: String? = nil,
            planEndDate: String? = nil,
            planName: String? = nil,
            planStartDate: String? = nil,
            recipientDomains: [Docusign.Esignature.RecipientDomain]? = nil,
            seatsAllowed: String? = nil,
            seatsInUse: String? = nil,
            status21CfrPart11: String? = nil,
            suspensionDate: String? = nil,
            suspensionStatus: String? = nil,
            useDisplayAppliance: Bool? = nil
        ) {
            self.accountIdGuid = accountIdGuid
            self.accountName = accountName
            self.accountSettings = accountSettings
            self.allowTransactionRooms = allowTransactionRooms
            self.billingPeriodDaysRemaining = billingPeriodDaysRemaining
            self.billingPeriodEndDate = billingPeriodEndDate
            self.billingPeriodEnvelopesAllowed = billingPeriodEnvelopesAllowed
            self.billingPeriodEnvelopesSent = billingPeriodEnvelopesSent
            self.billingPeriodStartDate = billingPeriodStartDate
            self.billingProfile = billingProfile
            self.brands = brands
            self.canUpgrade = canUpgrade
            self.connectPermission = connectPermission
            self.createdDate = createdDate
            self.currencyCode = currencyCode
            self.currentPlanId = currentPlanId
            self.displayApplianceStartUrl = displayApplianceStartUrl
            self.displayApplianceUrl = displayApplianceUrl
            self.distributorCode = distributorCode
            self.docuSignLandingUrl = docuSignLandingUrl
            self.dssValues = dssValues
            self.envelopeSendingBlocked = envelopeSendingBlocked
            self.envelopeUnitPrice = envelopeUnitPrice
            self.externalAccountId = externalAccountId
            self.forgottenPasswordQuestionsCount = forgottenPasswordQuestionsCount
            self.freeEnvelopeSendsRemainingForAdvancedDocGen = freeEnvelopeSendsRemainingForAdvancedDocGen
            self.isDowngrade = isDowngrade
            self.isFreeToTrialEligible = isFreeToTrialEligible
            self.paymentMethod = paymentMethod
            self.planClassification = planClassification
            self.planEndDate = planEndDate
            self.planName = planName
            self.planStartDate = planStartDate
            self.recipientDomains = recipientDomains
            self.seatsAllowed = seatsAllowed
            self.seatsInUse = seatsInUse
            self.status21CfrPart11 = status21CfrPart11
            self.suspensionDate = suspensionDate
            self.suspensionStatus = suspensionStatus
            self.useDisplayAppliance = useDisplayAppliance
        }
    }
}
