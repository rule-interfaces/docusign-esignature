public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningGroupInformation: Hashable, Sendable, JSON.Coded {
        public var groups: [Docusign.Esignature.SigningGroup]?

        public init(groups: [Docusign.Esignature.SigningGroup]? = nil) {
            self.groups = groups
        }
    }
}
