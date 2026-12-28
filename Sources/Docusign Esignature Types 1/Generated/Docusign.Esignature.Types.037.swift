import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectSalesforceObject: Hashable, Sendable, JSON.Coded {
        public var active: String?
        public var description: String?
        public var id: String?
        public var insert: String?
        @Named("onCompleteOnly")
        public var onCompleteOnly: String?
        @Named("selectFields")
        public var selectFields: [Docusign.Esignature.ConnectSalesforceField]?
        @Named("sfObject")
        public var sfObject: String?
        @Named("sfObjectName")
        public var sfObjectName: String?
        @Named("updateFields")
        public var updateFields: [Docusign.Esignature.ConnectSalesforceField]?

        public init(
            active: String? = nil,
            description: String? = nil,
            id: String? = nil,
            insert: String? = nil,
            onCompleteOnly: String? = nil,
            selectFields: [Docusign.Esignature.ConnectSalesforceField]? = nil,
            sfObject: String? = nil,
            sfObjectName: String? = nil,
            updateFields: [Docusign.Esignature.ConnectSalesforceField]? = nil
        ) {
            self.active = active
            self.description = description
            self.id = id
            self.insert = insert
            self.onCompleteOnly = onCompleteOnly
            self.selectFields = selectFields
            self.sfObject = sfObject
            self.sfObjectName = sfObjectName
            self.updateFields = updateFields
        }
    }
}
