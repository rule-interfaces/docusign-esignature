import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureAvailableMetadata: Hashable, Sendable, JSON.Coded {
        public var availabilty: String?
        @Named("featureName")
        public var featureName: String?

        public init(availabilty: String? = nil, featureName: String? = nil) {
            self.availabilty = availabilty
            self.featureName = featureName
        }
    }
}
