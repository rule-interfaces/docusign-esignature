import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationDefaults: Hashable, Sendable, JSON.Coded {
        @Named("apiEmailNotifications")
        public var apiEmailNotifications: Docusign.Esignature.NotificationDefaultSettings?
        @Named("emailNotifications")
        public var emailNotifications: Docusign.Esignature.NotificationDefaultSettings?

        @inline(never)
        public init(apiEmailNotifications: Docusign.Esignature.NotificationDefaultSettings? = nil, emailNotifications: Docusign.Esignature.NotificationDefaultSettings? = nil) {
            self.apiEmailNotifications = apiEmailNotifications
            self.emailNotifications = emailNotifications
        }
    }
}
