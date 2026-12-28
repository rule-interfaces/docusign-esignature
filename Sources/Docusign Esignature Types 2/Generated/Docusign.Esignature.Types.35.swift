import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvelopeCustomMetadata: Hashable, Sendable, JSON.Coded {
        @Named("envelopeCustomMetadataDetails")
        public var envelopeCustomMetadataDetails: [Docusign.Esignature.NameValue]?

        public init(envelopeCustomMetadataDetails: [Docusign.Esignature.NameValue]? = nil) {
            self.envelopeCustomMetadataDetails = envelopeCustomMetadataDetails
        }
    }
}
