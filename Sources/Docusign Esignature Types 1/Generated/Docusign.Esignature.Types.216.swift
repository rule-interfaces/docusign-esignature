import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignatureGroup: Hashable, Sendable, JSON.Coded {
        @Named("groupId")
        public var groupId: String?
        @Named("groupName")
        public var groupName: String?
        public var rights: String?

        public init(groupId: String? = nil, groupName: String? = nil, rights: String? = nil) {
            self.groupId = groupId
            self.groupName = groupName
            self.rights = rights
        }
    }
}
