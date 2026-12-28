import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventNotification: Hashable, Sendable, JSON.Coded {
        @Named("deliveryMode")
        public var deliveryMode: String?
        @Named("envelopeEvents")
        public var envelopeEvents: [Docusign.Esignature.EnvelopeEvent]?
        @Named("eventData")
        public var eventData: Docusign.Esignature.ConnectEventData?
        public var events: [String]?
        @Named("includeCertificateOfCompletion")
        public var includeCertificateOfCompletion: String?
        @Named("includeCertificateWithSoap")
        public var includeCertificateWithSoap: String?
        @Named("includeDocumentFields")
        public var includeDocumentFields: String?
        @Named("includeDocuments")
        public var includeDocuments: String?
        @Named("includeEnvelopeVoidReason")
        public var includeEnvelopeVoidReason: String?
        @Named("includeHMAC")
        public var includeHmac: String?
        @Named("includeOAuth")
        public var includeOAuth: String?
        @Named("includeSenderAccountAsCustomField")
        public var includeSenderAccountAsCustomField: String?
        @Named("includeTimeZone")
        public var includeTimeZone: String?
        @Named("integratorManaged")
        public var integratorManaged: String?
        @Named("loggingEnabled")
        public var loggingEnabled: String?
        @Named("recipientEvents")
        public var recipientEvents: [Docusign.Esignature.RecipientEvent]?
        @Named("requireAcknowledgment")
        public var requireAcknowledgment: String?
        @Named("signMessageWithX509Cert")
        public var signMessageWithX509Cert: String?
        @Named("soapNameSpace")
        public var soapNameSpace: String?
        public var url: String?
        @Named("useSoapInterface")
        public var useSoapInterface: String?

        public init(
            deliveryMode: String? = nil,
            envelopeEvents: [Docusign.Esignature.EnvelopeEvent]? = nil,
            eventData: Docusign.Esignature.ConnectEventData? = nil,
            events: [String]? = nil,
            includeCertificateOfCompletion: String? = nil,
            includeCertificateWithSoap: String? = nil,
            includeDocumentFields: String? = nil,
            includeDocuments: String? = nil,
            includeEnvelopeVoidReason: String? = nil,
            includeHmac: String? = nil,
            includeOAuth: String? = nil,
            includeSenderAccountAsCustomField: String? = nil,
            includeTimeZone: String? = nil,
            integratorManaged: String? = nil,
            loggingEnabled: String? = nil,
            recipientEvents: [Docusign.Esignature.RecipientEvent]? = nil,
            requireAcknowledgment: String? = nil,
            signMessageWithX509Cert: String? = nil,
            soapNameSpace: String? = nil,
            url: String? = nil,
            useSoapInterface: String? = nil
        ) {
            self.deliveryMode = deliveryMode
            self.envelopeEvents = envelopeEvents
            self.eventData = eventData
            self.events = events
            self.includeCertificateOfCompletion = includeCertificateOfCompletion
            self.includeCertificateWithSoap = includeCertificateWithSoap
            self.includeDocumentFields = includeDocumentFields
            self.includeDocuments = includeDocuments
            self.includeEnvelopeVoidReason = includeEnvelopeVoidReason
            self.includeHmac = includeHmac
            self.includeOAuth = includeOAuth
            self.includeSenderAccountAsCustomField = includeSenderAccountAsCustomField
            self.includeTimeZone = includeTimeZone
            self.integratorManaged = integratorManaged
            self.loggingEnabled = loggingEnabled
            self.recipientEvents = recipientEvents
            self.requireAcknowledgment = requireAcknowledgment
            self.signMessageWithX509Cert = signMessageWithX509Cert
            self.soapNameSpace = soapNameSpace
            self.url = url
            self.useSoapInterface = useSoapInterface
        }
    }
}
