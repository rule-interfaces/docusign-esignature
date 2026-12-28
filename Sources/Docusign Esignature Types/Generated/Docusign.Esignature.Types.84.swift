import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Notary: Hashable, Sendable, JSON.Coded {
        @Named("createdDate")
        public var createdDate: String?
        public var enabled: String?
        public var searchable: String?
        @Named("userInfo")
        public var userInfo: Docusign.Esignature.UserInformation?

        @inline(never)
        public init(createdDate: String? = nil, enabled: String? = nil, searchable: String? = nil, userInfo: Docusign.Esignature.UserInformation? = nil) {
            self.createdDate = createdDate
            self.enabled = enabled
            self.searchable = searchable
            self.userInfo = userInfo
        }
    }
}
