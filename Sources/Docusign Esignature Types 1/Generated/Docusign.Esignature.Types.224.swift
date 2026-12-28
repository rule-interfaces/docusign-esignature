import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalFile: Hashable, Sendable, JSON.Coded {
        public var date: String?
        @Named("hasCompositeTemplate")
        public var hasCompositeTemplate: String?
        public var id: String?
        public var img: String?
        public var name: String?
        @Named("ownerName")
        public var ownerName: String?
        public var size: String?
        public var supported: String?
        public var type: String?
        public var uri: String?

        public init(
            date: String? = nil,
            hasCompositeTemplate: String? = nil,
            id: String? = nil,
            img: String? = nil,
            name: String? = nil,
            ownerName: String? = nil,
            size: String? = nil,
            supported: String? = nil,
            type: String? = nil,
            uri: String? = nil
        ) {
            self.date = date
            self.hasCompositeTemplate = hasCompositeTemplate
            self.id = id
            self.img = img
            self.name = name
            self.ownerName = ownerName
            self.size = size
            self.supported = supported
            self.type = type
            self.uri = uri
        }
    }
}
