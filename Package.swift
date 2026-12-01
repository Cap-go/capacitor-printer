// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorPrinter",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorPrinter",
            targets: ["PrinterPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "PrinterPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/PrinterPlugin"),
        .testTarget(
            name: "PrinterPluginTests",
            dependencies: ["PrinterPlugin"],
            path: "ios/Tests/PrinterPluginTests")
    ]
)
