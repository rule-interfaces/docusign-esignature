import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationDefaultSettings: Hashable, Sendable, JSON.Coded {
        @Named("senderEmailNotifications")
        public var senderEmailNotifications: Docusign.Esignature.SenderEmailNotifications?
        @Named("signerEmailNotifications")
        public var signerEmailNotifications: Docusign.Esignature.SignerEmailNotifications?

        public init(senderEmailNotifications: Docusign.Esignature.SenderEmailNotifications? = nil, signerEmailNotifications: Docusign.Esignature.SignerEmailNotifications? = nil) {
            self.senderEmailNotifications = senderEmailNotifications
            self.signerEmailNotifications = signerEmailNotifications
        }
    }
}
