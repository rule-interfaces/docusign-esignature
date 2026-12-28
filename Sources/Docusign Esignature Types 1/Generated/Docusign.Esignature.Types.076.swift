import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ENoteConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("apiKey")
        public var apiKey: String?
        @Named("connectConfigured")
        public var connectConfigured: String?
        @Named("eNoteConfigured")
        public var eNoteConfigured: String?
        public var organization: String?
        public var password: String?
        @Named("userName")
        public var userName: String?

        public init(apiKey: String? = nil, connectConfigured: String? = nil, eNoteConfigured: String? = nil, organization: String? = nil, password: String? = nil, userName: String? = nil) {
            self.apiKey = apiKey
            self.connectConfigured = connectConfigured
            self.eNoteConfigured = eNoteConfigured
            self.organization = organization
            self.password = password
            self.userName = userName
        }
    }
}
