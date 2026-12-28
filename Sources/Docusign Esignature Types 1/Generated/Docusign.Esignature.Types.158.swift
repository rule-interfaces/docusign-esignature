import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectFailureResult: Hashable, Sendable, JSON.Coded {
        @Named("configId")
        public var configId: String?
        @Named("configUrl")
        public var configUrl: String?
        @Named("envelopeId")
        public var envelopeId: String?
        public var status: String?
        @Named("statusMessage")
        public var statusMessage: String?

        public init(configId: String? = nil, configUrl: String? = nil, envelopeId: String? = nil, status: String? = nil, statusMessage: String? = nil) {
            self.configId = configId
            self.configUrl = configUrl
            self.envelopeId = envelopeId
            self.status = status
            self.statusMessage = statusMessage
        }
    }
}
