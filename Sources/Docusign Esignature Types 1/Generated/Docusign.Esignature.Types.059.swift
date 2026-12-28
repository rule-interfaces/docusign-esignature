import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expirations: Hashable, Sendable, JSON.Coded {
        @Named("expireAfter")
        public var expireAfter: String?
        @Named("expireEnabled")
        public var expireEnabled: String?
        @Named("expireWarn")
        public var expireWarn: String?

        public init(expireAfter: String? = nil, expireEnabled: String? = nil, expireWarn: String? = nil) {
            self.expireAfter = expireAfter
            self.expireEnabled = expireEnabled
            self.expireWarn = expireWarn
        }
    }
}
