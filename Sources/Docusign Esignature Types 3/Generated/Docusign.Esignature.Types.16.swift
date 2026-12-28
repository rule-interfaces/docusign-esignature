import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerFormSendersResponse: Hashable, Sendable, JSON.Coded {
        @Named("endPosition")
        public var endPosition: Int32?
        @Named("nextUri")
        public var nextUri: String?
        @Named("powerFormSenders")
        public var powerFormSenders: [Docusign.Esignature.UserInfo]?
        @Named("previousUri")
        public var previousUri: String?
        @Named("resultSetSize")
        public var resultSetSize: Int32?
        @Named("startPosition")
        public var startPosition: Int32?
        @Named("totalSetSize")
        public var totalSetSize: Int32?

        public init(
            endPosition: Int32? = nil,
            nextUri: String? = nil,
            powerFormSenders: [Docusign.Esignature.UserInfo]? = nil,
            previousUri: String? = nil,
            resultSetSize: Int32? = nil,
            startPosition: Int32? = nil,
            totalSetSize: Int32? = nil
        ) {
            self.endPosition = endPosition
            self.nextUri = nextUri
            self.powerFormSenders = powerFormSenders
            self.previousUri = previousUri
            self.resultSetSize = resultSetSize
            self.startPosition = startPosition
            self.totalSetSize = totalSetSize
        }
    }
}
