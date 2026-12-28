public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartContractInformation: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var uri: String?

        public init(code: String? = nil, uri: String? = nil) {
            self.code = code
            self.uri = uri
        }
    }
}
