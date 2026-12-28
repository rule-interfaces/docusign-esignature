import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Filter: Hashable, Sendable, JSON.Coded {
        @Named("actionRequired")
        public var actionRequired: String?
        public var expires: String?
        @Named("folderIds")
        public var folderIds: String?
        @Named("fromDateTime")
        public var fromDateTime: String?
        @Named("isTemplate")
        public var isTemplate: String?
        public var order: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("searchTarget")
        public var searchTarget: String?
        @Named("searchText")
        public var searchText: String?
        public var status: String?
        @Named("toDateTime")
        public var toDateTime: String?

        public init(
            actionRequired: String? = nil,
            expires: String? = nil,
            folderIds: String? = nil,
            fromDateTime: String? = nil,
            isTemplate: String? = nil,
            order: String? = nil,
            orderBy: String? = nil,
            searchTarget: String? = nil,
            searchText: String? = nil,
            status: String? = nil,
            toDateTime: String? = nil
        ) {
            self.actionRequired = actionRequired
            self.expires = expires
            self.folderIds = folderIds
            self.fromDateTime = fromDateTime
            self.isTemplate = isTemplate
            self.order = order
            self.orderBy = orderBy
            self.searchTarget = searchTarget
            self.searchText = searchText
            self.status = status
            self.toDateTime = toDateTime
        }
    }
}
