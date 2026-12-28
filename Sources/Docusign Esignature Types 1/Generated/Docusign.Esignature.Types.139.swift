import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddOn: Hashable, Sendable, JSON.Coded {
        public var active: String?
        @Named("addOnId")
        public var addOnId: String?
        public var id: String?
        public var name: String?

        public init(active: String? = nil, addOnId: String? = nil, id: String? = nil, name: String? = nil) {
            self.active = active
            self.addOnId = addOnId
            self.id = id
            self.name = name
        }
    }
}
