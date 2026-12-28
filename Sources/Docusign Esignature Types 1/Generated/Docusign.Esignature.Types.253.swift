import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventResult: Hashable, Sendable, JSON.Coded {
        @Named("eventTimestamp")
        public var eventTimestamp: String?
        @Named("failureDescription")
        public var failureDescription: String?
        public var status: String?
        @Named("vendorFailureStatusCode")
        public var vendorFailureStatusCode: String?

        public init(eventTimestamp: String? = nil, failureDescription: String? = nil, status: String? = nil, vendorFailureStatusCode: String? = nil) {
            self.eventTimestamp = eventTimestamp
            self.failureDescription = failureDescription
            self.status = status
            self.vendorFailureStatusCode = vendorFailureStatusCode
        }
    }
}
