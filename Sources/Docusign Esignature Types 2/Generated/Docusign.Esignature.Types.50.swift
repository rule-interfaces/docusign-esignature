import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewUsersSummary: Hashable, Sendable, JSON.Coded {
        @Named("newUsers")
        public var newUsers: [Docusign.Esignature.NewUser]?

        public init(newUsers: [Docusign.Esignature.NewUser]? = nil) {
            self.newUsers = newUsers
        }
    }
}
