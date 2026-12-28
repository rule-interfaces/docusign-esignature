public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContactUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var contacts: [Docusign.Esignature.Contact]?

        public init(contacts: [Docusign.Esignature.Contact]? = nil) {
            self.contacts = contacts
        }
    }
}
