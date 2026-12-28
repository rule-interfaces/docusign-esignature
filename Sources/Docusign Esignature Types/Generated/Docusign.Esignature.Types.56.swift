public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerFormsFormDataResponse: Hashable, Sendable, JSON.Coded {
        public var envelopes: [Docusign.Esignature.PowerFormFormDataEnvelope]?

        public init(envelopes: [Docusign.Esignature.PowerFormFormDataEnvelope]? = nil) {
            self.envelopes = envelopes
        }
    }
}
