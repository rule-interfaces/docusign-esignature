import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceInformation: Hashable, Sendable, JSON.Coded {
        @Named("buildBranch")
        public var buildBranch: String?
        @Named("buildBranchDeployedDateTime")
        public var buildBranchDeployedDateTime: String?
        @Named("buildSHA")
        public var buildSha: String?
        @Named("buildVersion")
        public var buildVersion: String?
        @Named("linkedSites")
        public var linkedSites: [String]?
        @Named("serviceVersions")
        public var serviceVersions: [Docusign.Esignature.ServiceVersion]?

        public init(
            buildBranch: String? = nil,
            buildBranchDeployedDateTime: String? = nil,
            buildSha: String? = nil,
            buildVersion: String? = nil,
            linkedSites: [String]? = nil,
            serviceVersions: [Docusign.Esignature.ServiceVersion]? = nil
        ) {
            self.buildBranch = buildBranch
            self.buildBranchDeployedDateTime = buildBranchDeployedDateTime
            self.buildSha = buildSha
            self.buildVersion = buildVersion
            self.linkedSites = linkedSites
            self.serviceVersions = serviceVersions
        }
    }
}
