import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSalesforceField: Hashable, Sendable, JSON.Coded {
        @Named("dsAttribute")
        public var dsAttribute: String?
        @Named("dsLink")
        public var dsLink: String?
        @Named("dsNode")
        public var dsNode: String?
        public var id: String?
        @Named("sfField")
        public var sfField: String?
        @Named("sfFieldName")
        public var sfFieldName: String?
        @Named("sfFolder")
        public var sfFolder: String?
        @Named("sfLockedValue")
        public var sfLockedValue: String?

        public init(
            dsAttribute: String? = nil,
            dsLink: String? = nil,
            dsNode: String? = nil,
            id: String? = nil,
            sfField: String? = nil,
            sfFieldName: String? = nil,
            sfFolder: String? = nil,
            sfLockedValue: String? = nil
        ) {
            self.dsAttribute = dsAttribute
            self.dsLink = dsLink
            self.dsNode = dsNode
            self.id = id
            self.sfField = sfField
            self.sfFieldName = sfFieldName
            self.sfFolder = sfFolder
            self.sfLockedValue = sfLockedValue
        }
    }
}
