// swift-tools-version:5.9
//
// MAIPA-G Desktop: the Chromebook (Linux) app. Step 1 of the plan only proves that GTK 4 builds
// and opens a window. GTK comes from the system (apt libgtk-4-dev), pinned by the CI image, so no
// unpinned Swift package is pulled in for it.

import PackageDescription

let package = Package(
    name: "MAIPAGDesktop",
    targets: [
        .systemLibrary(
            name: "CGtk",
            pkgConfig: "gtk4",
            providers: [.apt(["libgtk-4-dev"])]
        ),
        .executableTarget(
            name: "MAIPAGDesktop",
            dependencies: ["CGtk"]
        ),
    ]
)
