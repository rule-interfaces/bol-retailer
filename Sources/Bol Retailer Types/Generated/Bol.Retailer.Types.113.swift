public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAssets: Hashable, Sendable, JSON.Coded {
        public var usage: Bol.Retailer.ProductAssets.Usage
        public var order: Int32
        public var variants: [Bol.Retailer.ProductAssetsVariants]

        public init(usage: Bol.Retailer.ProductAssets.Usage, order: Int32, variants: [Bol.Retailer.ProductAssetsVariants]) {
            self.usage = usage
            self.order = order
            self.variants = variants
        }
    }
}

extension Bol.Retailer.ProductAssets.Usage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PRIMARY": .primary
            case "ADDITIONAL": .additional
            case "IMAGE": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .primary: "PRIMARY"
        case .additional: "ADDITIONAL"
        case .image: "IMAGE"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ProductAssets {
    public enum Usage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case primary
        case additional
        case image
        case other(String)
    }
}
