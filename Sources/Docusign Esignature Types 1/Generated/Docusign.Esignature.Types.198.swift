import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OfflineAttributes: Hashable, Sendable, JSON.Coded {
        @Named("accountEsignId")
        public var accountEsignId: String?
        @Named("deviceModel")
        public var deviceModel: String?
        @Named("deviceName")
        public var deviceName: String?
        @Named("gpsLatitude")
        public var gpsLatitude: String?
        @Named("gpsLongitude")
        public var gpsLongitude: String?
        @Named("offlineSigningHash")
        public var offlineSigningHash: String?

        public init(accountEsignId: String? = nil, deviceModel: String? = nil, deviceName: String? = nil, gpsLatitude: String? = nil, gpsLongitude: String? = nil, offlineSigningHash: String? = nil) {
            self.accountEsignId = accountEsignId
            self.deviceModel = deviceModel
            self.deviceName = deviceName
            self.gpsLatitude = gpsLatitude
            self.gpsLongitude = gpsLongitude
            self.offlineSigningHash = offlineSigningHash
        }
    }
}
