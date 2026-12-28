import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkingDay: Hashable, Sendable, JSON.Coded {
        @Named("dayOfWeek")
        public var dayOfWeek: Bol.Retailer.WorkingDay.DayOfWeek
        @Named("isDeliveryDay")
        public var isDeliveryDay: Bool
        @Named("minCarrierDeliveryDays")
        public var minCarrierDeliveryDays: Int32
        @Named("maxCarrierDeliveryDays")
        public var maxCarrierDeliveryDays: Int32
        @Named("latestOrderTime")
        public var latestOrderTime: String?

        public init(dayOfWeek: Bol.Retailer.WorkingDay.DayOfWeek, isDeliveryDay: Bool, minCarrierDeliveryDays: Int32, maxCarrierDeliveryDays: Int32, latestOrderTime: String? = nil) {
            self.dayOfWeek = dayOfWeek
            self.isDeliveryDay = isDeliveryDay
            self.minCarrierDeliveryDays = minCarrierDeliveryDays
            self.maxCarrierDeliveryDays = maxCarrierDeliveryDays
            self.latestOrderTime = latestOrderTime
        }
    }
}

extension Bol.Retailer.WorkingDay.DayOfWeek {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MONDAY": .monday
            case "TUESDAY": .tuesday
            case "WEDNESDAY": .wednesday
            case "THURSDAY": .thursday
            case "FRIDAY": .friday
            case "SATURDAY": .saturday
            case "SUNDAY": .sunday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monday: "MONDAY"
        case .tuesday: "TUESDAY"
        case .wednesday: "WEDNESDAY"
        case .thursday: "THURSDAY"
        case .friday: "FRIDAY"
        case .saturday: "SATURDAY"
        case .sunday: "SUNDAY"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.WorkingDay {
    public enum DayOfWeek: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monday
        case tuesday
        case wednesday
        case thursday
        case friday
        case saturday
        case sunday
        case other(String)
    }
}
