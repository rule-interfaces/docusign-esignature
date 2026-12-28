import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureGroupDef: Hashable, Sendable, JSON.Coded {
        @Named("groupId")
        public var groupId: String?
        public var rights: String?

        public init(groupId: String? = nil, rights: String? = nil) {
            self.groupId = groupId
            self.rights = rights
        }
    }
}
