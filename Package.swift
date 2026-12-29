// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "docusign-esignature",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Docusign Esignature", targets: ["Docusign Esignature"]),
        .library(name: "Docusign Esignature HTTP Client", targets: ["Docusign Esignature HTTP Client"]),
        .library(name: "Docusign Esignature Test Support", targets: ["Docusign Esignature Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Docusign Esignature HTTP Client: the account's base address and the access token over http-client"),
        .trait(name: "Generator", description: "Docusign Esignature Generator: writes the Generated folders from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/docusign-publications", branch: "main"),
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Multipart"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Macros"]),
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
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Docusign Esignature",
            dependencies: [
                .product(name: "Docusign", package: "docusign-publications"),
                .target(name: "Docusign Esignature Calls 1"),
                .target(name: "Docusign Esignature Calls 2"),
                .target(name: "Docusign Esignature Contracts 1"),
                .target(name: "Docusign Esignature Contracts 2"),
                .target(name: "Docusign Esignature Contracts 3"),
                .target(name: "Docusign Esignature Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
            ]
        ),
        .target(
            name: "Docusign Esignature Calls 1",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .target(name: "Docusign Esignature Contracts 1"),
                .target(name: "Docusign Esignature Contracts 2"),
                .target(name: "Docusign Esignature Contracts 3"),
                .target(name: "Docusign Esignature Types"),
                .target(name: "Docusign Esignature Types 1"),
                .target(name: "Docusign Esignature Types 2"),
                .target(name: "Docusign Esignature Types 3"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docusign Esignature Calls 2",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .target(name: "Docusign Esignature Calls 1"),
                .target(name: "Docusign Esignature Contracts 1"),
                .target(name: "Docusign Esignature Contracts 2"),
                .target(name: "Docusign Esignature Contracts 3"),
                .target(name: "Docusign Esignature Types"),
                .target(name: "Docusign Esignature Types 1"),
                .target(name: "Docusign Esignature Types 2"),
                .target(name: "Docusign Esignature Types 3"),
            ]
        ),
        .target(
            name: "Docusign Esignature Contracts 1",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .target(name: "Docusign Esignature Types"),
                .target(name: "Docusign Esignature Types 1"),
                .target(name: "Docusign Esignature Types 2"),
                .target(name: "Docusign Esignature Types 3"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Multipart", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docusign Esignature Contracts 2",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .target(name: "Docusign Esignature Types"),
                .target(name: "Docusign Esignature Types 1"),
                .target(name: "Docusign Esignature Types 2"),
                .target(name: "Docusign Esignature Types 3"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docusign Esignature Contracts 3",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .target(name: "Docusign Esignature Types"),
                .target(name: "Docusign Esignature Types 1"),
                .target(name: "Docusign Esignature Types 2"),
                .target(name: "Docusign Esignature Types 3"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docusign Esignature HTTP Client",
            dependencies: [
                .target(name: "Docusign Esignature"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .target(
            name: "Docusign Esignature Test Support",
            dependencies: [
                .target(name: "Docusign Esignature")
            ]
        ),
        .target(
            name: "Docusign Esignature Types",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .target(name: "Docusign Esignature Types 1"),
                .target(name: "Docusign Esignature Types 2"),
                .target(name: "Docusign Esignature Types 3"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docusign Esignature Types 1",
            dependencies: [
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Docusign", package: "docusign-publications"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docusign Esignature Types 2",
            dependencies: [
                .product(name: "Coder Macros", package: "coder"),
                .target(name: "Docusign Esignature Types 1"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .target(
            name: "Docusign Esignature Types 3",
            dependencies: [
                .product(name: "Coder Macros", package: "coder"),
                .target(name: "Docusign Esignature Types 1"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json"),
            ]
        ),
        .executableTarget(
            name: "Docusign Esignature Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Docusign Esignature Tests",
            dependencies: [
                .target(name: "Docusign Esignature"),
                .target(name: "Docusign Esignature HTTP Client"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
            ]
        ),
        .testTarget(
            name: "Docusign Esignature Test Support Tests",
            dependencies: [
                .target(name: "Docusign Esignature"),
                .target(name: "Docusign Esignature Test Support"),
                .product(name: "Byte", package: "byte"),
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
