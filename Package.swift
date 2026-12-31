// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "bol-retailer",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Bol Retailer", targets: ["Bol Retailer"]),
        .library(name: "Bol Retailer HTTP Client", targets: ["Bol Retailer HTTP Client"]),
        .library(name: "Bol Retailer Notifications", targets: ["Bol Retailer Notifications"]),
        .library(name: "Bol Retailer Test Support", targets: ["Bol Retailer Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Bol Retailer HTTP Client: bol's token, asked for with a client id and secret, over http-client"),
        .trait(name: "Notifications", description: "Bol Retailer Notifications: the messages bol pushes, and the check of their signature"),
        .trait(name: "Generator", description: "Bol Retailer Generator: writes the Generated folders from the pinned descriptions"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/bol-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Multipart"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["IETF_RFC_3339", "IETF_RFC_4648", "IETF_RFC_9562", "Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/json",
            branch: "main",
            traits: [
                "IETF_RFC_3339", "IETF_RFC_4648", "IETF_RFC_9562", "Macros",
                .trait(name: "IETF_RFC_3986", condition: .when(traits: ["Notifications"])),
                .trait(name: "ISO_3166", condition: .when(traits: ["Notifications"])),
            ]
        ),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/clock", branch: "main"),
        .package(url: "https://github.com/rule-codes/gs1-general-specifications-standard", branch: "main", traits: ["Form", "JSON"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5280", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6749", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8017", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9207", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9562", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-3166-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8824-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8825-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/oauth", branch: "main"),
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
    ],
    targets: [
        .target(
            name: "Bol Retailer Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard"),
                .product(name: "GS1 General Specifications Standard JSON", package: "gs1-general-specifications-standard"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 4648", package: "json"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Bol", package: "bol-publications"),
            ]
        ),
        .target(
            name: "Bol Retailer",
            dependencies: [
                .target(name: "Bol Retailer Types"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 4122", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "GS1 General Specifications Standard", package: "gs1-general-specifications-standard"),
                .product(name: "GS1 General Specifications Standard Form", package: "gs1-general-specifications-standard"),
                .product(name: "GS1 General Specifications Standard JSON", package: "gs1-general-specifications-standard"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 9562", package: "json"),
                .product(name: "JSON Macros", package: "json"),
                .product(name: "Bol", package: "bol-publications"),
            ]
        ),
        .target(
            name: "Bol Retailer HTTP Client",
            dependencies: [
                .target(name: "Bol Retailer"),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6749", package: "ietf-rfc-6749", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9207", package: "ietf-rfc-9207", condition: .when(traits: ["HTTPClient"])),
                .product(name: "OAuth", package: "oauth", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Bol Retailer Notifications",
            dependencies: [
                .target(name: "Bol Retailer Types"),
                .product(name: "Byte", package: "byte", condition: .when(traits: ["Notifications"])),
                .product(name: "Coder", package: "coder", condition: .when(traits: ["Notifications"])),
                .product(name: "Coder Macros", package: "coder", condition: .when(traits: ["Notifications"])),
                .product(
                    name: "GS1 General Specifications Standard",
                    package: "gs1-general-specifications-standard",
                    condition: .when(traits: ["Notifications"])
                ),
                .product(
                    name: "GS1 General Specifications Standard JSON",
                    package: "gs1-general-specifications-standard",
                    condition: .when(traits: ["Notifications"])
                ),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339", condition: .when(traits: ["Notifications"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["Notifications"])),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648", condition: .when(traits: ["Notifications"])),
                .product(name: "IETF RFC 5280", package: "ietf-rfc-5280", condition: .when(traits: ["Notifications"])),
                .product(name: "IETF RFC 8017", package: "ietf-rfc-8017", condition: .when(traits: ["Notifications"])),
                .product(name: "ISO 3166-1", package: "iso-3166-1", condition: .when(traits: ["Notifications"])),
                .product(name: "ISO 8824-1", package: "iso-8824-1", condition: .when(traits: ["Notifications"])),
                .product(name: "ISO 8825-1", package: "iso-8825-1", condition: .when(traits: ["Notifications"])),
                .product(name: "JSON", package: "json", condition: .when(traits: ["Notifications"])),
                .product(name: "JSON IETF RFC 3339", package: "json", condition: .when(traits: ["Notifications"])),
                .product(name: "JSON IETF RFC 3986", package: "json", condition: .when(traits: ["Notifications"])),
                .product(name: "JSON ISO 3166", package: "json", condition: .when(traits: ["Notifications"])),
                .product(name: "JSON Macros", package: "json", condition: .when(traits: ["Notifications"])),
                .product(name: "Product Macro", package: "product", condition: .when(traits: ["Notifications"])),
            ]
        ),
        .target(
            name: "Bol Retailer Test Support",
            dependencies: [
                .target(name: "Bol Retailer")
            ]
        ),
        .executableTarget(
            name: "Bol Retailer Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Bol Retailer Tests",
            dependencies: [
                .target(name: "Bol Retailer"),
                .target(name: "Bol Retailer HTTP Client"),
                .target(name: "Bol Retailer Notifications"),
                .target(name: "Bol Retailer Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Clock Concurrency", package: "clock", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6749", package: "ietf-rfc-6749", condition: .when(traits: ["HTTPClient"])),
                .product(name: "Time", package: "time", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .testTarget(
            name: "Bol Retailer Test Support Tests",
            dependencies: [
                .target(name: "Bol Retailer"),
                .target(name: "Bol Retailer Test Support"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
