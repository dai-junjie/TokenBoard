// swift-tools-version: 6.0

import Foundation
import PackageDescription

let teamBuddyOnly = ProcessInfo.processInfo.environment["TOKENBOARD_EDITION"] == "teambuddy"
let micuCoreSources = [
    "MicuAccountStore.swift", "MicuClient.swift", "MicuCredentialsStore.swift",
    "MicuSnapshot.swift", "MicuWebLogin.swift", "MicuWebSession.swift"
]

let package = Package(
    name: "LabforgeMenuBar",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .library(
            name: "LabforgeCore",
            targets: ["LabforgeCore"]
        ),
        .executable(
            name: "LabforgeMenuBarApp",
            targets: ["LabforgeMenuBarApp"]
        ),
        .executable(
            name: "LabforgeVerify",
            targets: ["LabforgeVerify"]
        ),
        .executable(
            name: "LabforgeLiveCheck",
            targets: ["LabforgeLiveCheck"]
        )
    ] + (teamBuddyOnly ? [] : [
        .executable(name: "MicuVerify", targets: ["MicuVerify"])
    ]),
    targets: [
        .target(
            name: "LabforgeCore",
            exclude: ["DefaultLabforgeCredentials.swift", "DefaultLabforgeCredentials.swift.example"]
                + (teamBuddyOnly ? micuCoreSources : [])
        ),
        .executableTarget(
            name: "LabforgeMenuBarApp",
            dependencies: ["LabforgeCore"],
            exclude: teamBuddyOnly ? ["MicuLoginWindowController.swift"] : [],
            swiftSettings: teamBuddyOnly ? [] : [.define("TOKENBOARD_MICU")]
        ),
        .executableTarget(
            name: "LabforgeVerify",
            dependencies: ["LabforgeCore"]
        ),
        .executableTarget(
            name: "LabforgeLiveCheck",
            dependencies: ["LabforgeCore"]
        )
    ] + (teamBuddyOnly ? [] : [
        .executableTarget(name: "MicuOAuthVerify", dependencies: ["LabforgeCore"]),
        .executableTarget(name: "MicuVerify", dependencies: ["LabforgeCore"])
    ])
)
