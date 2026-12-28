import Coder_Macros
public import Docusign_Esignature_Types_1
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockInformation: Hashable, Sendable, JSON.Coded {
        @Named("errorDetails")
        public var errorDetails: Docusign.Esignature.ErrorDetails?
        @Named("lockDurationInSeconds")
        public var lockDurationInSeconds: String?
        @Named("lockedByApp")
        public var lockedByApp: String?
        @Named("lockedByUser")
        public var lockedByUser: Docusign.Esignature.UserInfo?
        @Named("lockedUntilDateTime")
        public var lockedUntilDateTime: String?
        @Named("lockToken")
        public var lockToken: String?
        @Named("lockType")
        public var lockType: String?
        @Named("useScratchPad")
        public var useScratchPad: String?

        public init(
            errorDetails: Docusign.Esignature.ErrorDetails? = nil,
            lockDurationInSeconds: String? = nil,
            lockedByApp: String? = nil,
            lockedByUser: Docusign.Esignature.UserInfo? = nil,
            lockedUntilDateTime: String? = nil,
            lockToken: String? = nil,
            lockType: String? = nil,
            useScratchPad: String? = nil
        ) {
            self.errorDetails = errorDetails
            self.lockDurationInSeconds = lockDurationInSeconds
            self.lockedByApp = lockedByApp
            self.lockedByUser = lockedByUser
            self.lockedUntilDateTime = lockedUntilDateTime
            self.lockToken = lockToken
            self.lockType = lockType
            self.useScratchPad = useScratchPad
        }
    }
}
