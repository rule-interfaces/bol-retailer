import Coder_Macros
public import JSON
public import JSON_Macros

extension Bol.Retailer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductAssetsVariants: Hashable, Sendable, JSON.Coded {
        public var size: Bol.Retailer.ProductAssetsVariants.Size
        public var width: Int32
        public var height: Int32
        @Named("mimeType")
        public var mimeType: Bol.Retailer.ProductAssetsVariants.MimeType
        public var url: String

        public init(size: Bol.Retailer.ProductAssetsVariants.Size, width: Int32, height: Int32, mimeType: Bol.Retailer.ProductAssetsVariants.MimeType, url: String) {
            self.size = size
            self.width = width
            self.height = height
            self.mimeType = mimeType
            self.url = url
        }
    }
}

extension Bol.Retailer.ProductAssetsVariants.Size {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "small": .small
            case "medium": .medium
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .small: "small"
        case .medium: "medium"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ProductAssetsVariants.MimeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "image/jpeg": .imageJpeg
            case "application/pdf": .applicationPdf
            case "application/x-mpegurl": .applicationXMpegurl
            case "video/mp4": .videoMp4
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .imageJpeg: "image/jpeg"
        case .applicationPdf: "application/pdf"
        case .applicationXMpegurl: "application/x-mpegurl"
        case .videoMp4: "video/mp4"
        case .other(let value): value
        }
    }
}

extension Bol.Retailer.ProductAssetsVariants {
    public enum Size: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case small
        case medium
        case other(String)
    }
}

extension Bol.Retailer.ProductAssetsVariants {
    public enum MimeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case imageJpeg
        case applicationPdf
        case applicationXMpegurl
        case videoMp4
        case other(String)
    }
}
