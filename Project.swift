import ProjectDescription

//let project = Project(
//    name: "S7Manager",
//    targets: [
//        .target(
//            name: "S7Manager",
//            destinations: .iOS,
//            product: .app,
//            bundleId: "dev.tuist.S7Manager",
//            infoPlist: .extendingDefault(
//                with: [
//                    "UILaunchScreen": [
//                        "UIColorName": "",
//                        "UIImageName": "",
//                    ],
//                ]
//            ),
//            buildableFolders: [
//                "S7Manager/Sources",
//                "S7Manager/Resources",
//            ],
//            dependencies: []
//        ),
//        .target(
//            name: "S7ManagerTests",
//            destinations: .iOS,
//            product: .unitTests,
//            bundleId: "dev.tuist.S7ManagerTests",
//            infoPlist: .default,
//            buildableFolders: [
//                "S7Manager/Tests"
//            ],
//            dependencies: [.target(name: "S7Manager")]
//        ),
//    ]
//)

private let bundleId = "dev.s7.ios.S7Manager"
private let projectName = "S7Manager"
private let version: String = "0.0.1"
private let bundleVersion: String = "1"
private let iosTargetVersion: String = "16.0"
private let basePath: String = "S7Manager"

let project = Project(
    name: projectName,
    packages: [
        
    ],
    settings: Settings.settings(configurations: makeConfiguration()),
    targets: [
        .target(
            name: "iOS",
            destinations: [.iPhone],
            product: .app,
            bundleId: bundleId,
            deploymentTargets: .iOS(iosTargetVersion),
            infoPlist: makeInfoPlist(),
            sources: ["\(basePath)/Sources/**"],
            resources: ["\(basePath)/Resources/**"],
            dependencies: [
                
            ],
            settings: baseSetting()
            
        )
    ]
)
    
private func makeConfiguration() -> [Configuration] {
    let debug: Configuration = Configuration.debug(name: "debug", xcconfig: "Configs/Debug.xcconfig")
    let release: Configuration = Configuration.release(name: "release", xcconfig: "Configs/Release.xcconfig")
    return [debug, release]
}

private func makeInfoPlist(merging other: [String : Plist.Value] = [:]) -> InfoPlist {
    var extendedPlist: [String : Plist.Value] = [:]
    extendedPlist = ["UIApplicationSceneManifest": .dictionary(["UIApplicationSupportsMultipleScenes": .boolean(false)]),
                     "UILaunchScreen": .array([]),
                     "UISupportedInterfaceOrientations": .array([.string("UIInterfaceOrientationPortrait")]),
                     "CFBundleShortVersionString": .string(version),
                     "CFBundleVersion": .string(bundleVersion),
                     "CFBundleDisplayName": .string("$(APP_DISPLAY_NAME)")
                    ]
    other.forEach { (key: String, value: Plist.Value) in
        extendedPlist[key] = value
    }
    return .extendingDefault(with: extendedPlist)
}

private func baseSetting() -> Settings {
    
    return Settings.settings(configurations: [], defaultSettings: .recommended)
}
