import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_2
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectConfigResults: Hashable, Sendable, JSON.Coded {
        public var configurations: [Docusign.Esignature.ConnectCustomConfiguration]?
        @Named("totalRecords")
        public var totalRecords: String?

        public init(configurations: [Docusign.Esignature.ConnectCustomConfiguration]? = nil, totalRecords: String? = nil) {
            self.configurations = configurations
            self.totalRecords = totalRecords
        }
    }
}
