import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionInstance: Hashable, Sendable, JSON.Coded {
        @Named("connectionKey")
        public var connectionKey: String?
        @Named("connectionValue")
        public var connectionValue: String?

        public init(connectionKey: String? = nil, connectionValue: String? = nil) {
            self.connectionKey = connectionKey
            self.connectionValue = connectionValue
        }
    }
}
