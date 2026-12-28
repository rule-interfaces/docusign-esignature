import Coder_Macros
public import Docusign_Esignature_Types_1
public import Docusign_Esignature_Types_3
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberSharedItems: Hashable, Sendable, JSON.Coded {
        public var envelopes: [Docusign.Esignature.SharedItem]?
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        public var folders: [Docusign.Esignature.FolderSharedItem]?
        public var templates: [Docusign.Esignature.TemplateSharedItem]?
        public var user: Docusign.Esignature.UserInfo?

        public init(
            envelopes: [Docusign.Esignature.SharedItem]? = nil,
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            folders: [Docusign.Esignature.FolderSharedItem]? = nil,
            templates: [Docusign.Esignature.TemplateSharedItem]? = nil,
            user: Docusign.Esignature.UserInfo? = nil
        ) {
            self.envelopes = envelopes
            self.errorDetails = errorDetails
            self.folders = folders
            self.templates = templates
            self.user = user
        }
    }
}
