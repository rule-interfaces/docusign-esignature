import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberGroupSharedItem: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var group: Docusign.Esignature.Group?
        public var shared: String?

        public init(errorDetails: Docusign.Esignature.ErrorDetails? = nil, group: Docusign.Esignature.Group? = nil, shared: String? = nil) {
            self.errorDetails = errorDetails
            self.group = group
            self.shared = shared
        }
    }
}
