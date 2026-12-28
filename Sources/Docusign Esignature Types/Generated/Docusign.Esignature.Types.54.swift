import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionProfileInformation: Hashable, Sendable, JSON.Coded {
        @Named("permissionProfiles")
        public var permissionProfiles: [Docusign.Esignature.PermissionProfile]?

        public init(permissionProfiles: [Docusign.Esignature.PermissionProfile]? = nil) {
            self.permissionProfiles = permissionProfiles
        }
    }
}
