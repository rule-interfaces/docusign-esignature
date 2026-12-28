import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandResourcesList: Hashable, Sendable, JSON.Coded {
        @Named("resourcesContentTypes")
        public var resourcesContentTypes: [Docusign.Esignature.BrandResources]?

        public init(resourcesContentTypes: [Docusign.Esignature.BrandResources]? = nil) {
            self.resourcesContentTypes = resourcesContentTypes
        }
    }
}
