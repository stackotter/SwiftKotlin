// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "Kotlin",
    platforms: [
        .macOS(.v15)
    ],
    products: [
        .library(
            name: "Kotlin",
            targets: ["Kotlin"]
        ),
        .library(
            name: "KotlinJVM",
            targets: ["KotlinJVM"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/stackotter/swift-java.git",
            .upToNextMinor(from: "0.5.1"),
        ),
        .package(
            url: "https://github.com/stackotter/SwiftJavaLang.git",
            .upToNextMinor(from: "0.3.0")
        )
    ],
    targets: [
        .target(
            name: "Kotlin"
        ),
        .target(
            name: "KotlinJVM",
            dependencies: [
                .product(
                    name: "SwiftJava",
                    package: "swift-java"
                ),
                .product(
                    name: "JavaIO",
                    package: "swift-java"
                ),
                .product(
                    name: "JavaNet",
                    package: "swift-java"
                ),
                .product(
                    name: "JavaUtilFunction",
                    package: "swift-java"
                ),
                .product(
                    name: "JavaLangReflect",
                    package: "swift-java"
                ),
                .product(
                    name: "JavaLang",
                    package: "SwiftJavaLang"
                ),
                .product(
                    name: "JavaLangUtil",
                    package: "SwiftJavaLang"
                ),
                "Kotlin"
            ],
            exclude: ["swift-java.config"],
            swiftSettings: [
              .swiftLanguageMode(.v5),
            ]
        ),
        .testTarget(
            name: "KotlinTests",
            dependencies: ["Kotlin"]
        )
    ]
)
