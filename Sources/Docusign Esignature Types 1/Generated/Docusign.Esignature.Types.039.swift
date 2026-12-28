import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SettingsMetadata: Hashable, Sendable, JSON.Coded {
        @Named("is21CFRPart11")
        public var is21CfrPart11: String?
        public var options: [String]?
        public var rights: String?
        @Named("uiHint")
        public var uiHint: String?
        @Named("uiOrder")
        public var uiOrder: String?
        @Named("uiType")
        public var uiType: String?

        public init(is21CfrPart11: String? = nil, options: [String]? = nil, rights: String? = nil, uiHint: String? = nil, uiOrder: String? = nil, uiType: String? = nil) {
            self.is21CfrPart11 = is21CfrPart11
            self.options = options
            self.rights = rights
            self.uiHint = uiHint
            self.uiOrder = uiOrder
            self.uiType = uiType
        }
    }
}
