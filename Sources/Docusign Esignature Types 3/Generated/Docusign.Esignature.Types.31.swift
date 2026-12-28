import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecipientAdditionalNotification: Hashable, Sendable, JSON.Coded {
        @Named("phoneNumber")
        public var phoneNumber: Docusign.Esignature.RecipientPhoneNumber?
        @Named("secondaryDeliveryMethod")
        public var secondaryDeliveryMethod: String?
        @Named("secondaryDeliveryMethodMetadata")
        public var secondaryDeliveryMethodMetadata: Docusign.Esignature.PropertyMetadata?
        @Named("secondaryDeliveryStatus")
        public var secondaryDeliveryStatus: String?

        public init(
            phoneNumber: Docusign.Esignature.RecipientPhoneNumber? = nil,
            secondaryDeliveryMethod: String? = nil,
            secondaryDeliveryMethodMetadata: Docusign.Esignature.PropertyMetadata? = nil,
            secondaryDeliveryStatus: String? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.secondaryDeliveryMethod = secondaryDeliveryMethod
            self.secondaryDeliveryMethodMetadata = secondaryDeliveryMethodMetadata
            self.secondaryDeliveryStatus = secondaryDeliveryStatus
        }
    }
}
