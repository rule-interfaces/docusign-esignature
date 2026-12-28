public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AskAnAdmin: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var message: String?
        public var name: String?
        public var phone: String?

        public init(email: String? = nil, message: String? = nil, name: String? = nil, phone: String? = nil) {
            self.email = email
            self.message = message
            self.name = name
            self.phone = phone
        }
    }
}
