import Coder_Macros
public import JSON
public import JSON_Macros

extension Docusign.Esignature {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalePolicyTab: Hashable, Sendable, JSON.Coded {
        @Named("addressFormat")
        public var addressFormat: String?
        @Named("calendarType")
        public var calendarType: String?
        @Named("cultureName")
        public var cultureName: String?
        @Named("currencyCode")
        public var currencyCode: String?
        @Named("currencyNegativeFormat")
        public var currencyNegativeFormat: String?
        @Named("currencyPositiveFormat")
        public var currencyPositiveFormat: String?
        @Named("customDateFormat")
        public var customDateFormat: String?
        @Named("customTimeFormat")
        public var customTimeFormat: String?
        @Named("dateFormat")
        public var dateFormat: String?
        @Named("initialFormat")
        public var initialFormat: String?
        @Named("nameFormat")
        public var nameFormat: String?
        @Named("timeFormat")
        public var timeFormat: String?
        @Named("timeZone")
        public var timeZone: String?
        @Named("useLongCurrencyFormat")
        public var useLongCurrencyFormat: String?

        public init(
            addressFormat: String? = nil,
            calendarType: String? = nil,
            cultureName: String? = nil,
            currencyCode: String? = nil,
            currencyNegativeFormat: String? = nil,
            currencyPositiveFormat: String? = nil,
            customDateFormat: String? = nil,
            customTimeFormat: String? = nil,
            dateFormat: String? = nil,
            initialFormat: String? = nil,
            nameFormat: String? = nil,
            timeFormat: String? = nil,
            timeZone: String? = nil,
            useLongCurrencyFormat: String? = nil
        ) {
            self.addressFormat = addressFormat
            self.calendarType = calendarType
            self.cultureName = cultureName
            self.currencyCode = currencyCode
            self.currencyNegativeFormat = currencyNegativeFormat
            self.currencyPositiveFormat = currencyPositiveFormat
            self.customDateFormat = customDateFormat
            self.customTimeFormat = customTimeFormat
            self.dateFormat = dateFormat
            self.initialFormat = initialFormat
            self.nameFormat = nameFormat
            self.timeFormat = timeFormat
            self.timeZone = timeZone
            self.useLongCurrencyFormat = useLongCurrencyFormat
        }
    }
}
