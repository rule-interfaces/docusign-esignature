import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowngradeRequestInformation: Hashable, Sendable, JSON.Coded {
        @Named("downgradeRequestCreation")
        public var downgradeRequestCreation: String?
        @Named("downgradeRequestProductId")
        public var downgradeRequestProductId: String?
        @Named("downgradeRequestStatus")
        public var downgradeRequestStatus: String?

        public init(downgradeRequestCreation: String? = nil, downgradeRequestProductId: String? = nil, downgradeRequestStatus: String? = nil) {
            self.downgradeRequestCreation = downgradeRequestCreation
            self.downgradeRequestProductId = downgradeRequestProductId
            self.downgradeRequestStatus = downgradeRequestStatus
        }
    }
}
