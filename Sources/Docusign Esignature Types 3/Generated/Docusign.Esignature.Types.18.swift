public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningGroupUsers: Hashable, Sendable, JSON.Coded {
        public var users: [Docusign.Esignature.SigningGroupUser]?

        public init(users: [Docusign.Esignature.SigningGroupUser]? = nil) {
            self.users = users
        }
    }
}
