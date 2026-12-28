public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotaryResult: Hashable, Sendable, JSON.Coded {
        public var jurisdictions: [Docusign.Esignature.Jurisdiction]?
        public var notary: Docusign.Esignature.Notary?

        @inline(never)
        public init(jurisdictions: [Docusign.Esignature.Jurisdiction]? = nil, notary: Docusign.Esignature.Notary? = nil) {
            self.jurisdictions = jurisdictions
            self.notary = notary
        }
    }
}
