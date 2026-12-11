// swift-tools-version: 5.9
import Foundation
import PackageDescription

// NeetCode submissions all declare `class Solution`, so each file is built as its own
// module, named <folder>_<file>. Targets are discovered from disk as <topic>/<folder>/<file>.swift.
//
// SwiftPM caches this manifest's result. If a new file gives "no such module", make any edit
// here (bumping the number below is enough) and save to force a rescan.
// Rescan: 1

let fileManager = FileManager.default
let root = Context.packageDirectory

func contents(of path: String) -> [String] {
    ((try? fileManager.contentsOfDirectory(atPath: "\(root)/\(path)")) ?? [])
        .filter { !$0.hasPrefix(".") }
        .sorted()
}

/// "two-integer-sum" -> "two_integer_sum", so the name is a valid module identifier.
func identifier(_ name: String) -> String {
    let mapped = String(name.map { $0.isASCII && ($0.isLetter || $0.isNumber) ? $0 : "_" })
    return mapped.first?.isNumber == true ? "_" + mapped : mapped
}

var targets: [Target] = []
var usedNames: Set<String> = []

for topic in contents(of: "") where topic != "Playground" {
    for problem in contents(of: topic) {
        let path = "\(topic)/\(problem)"
        let files = contents(of: path)
        for file in files where file.hasSuffix(".swift") {
            var name = identifier("\(problem)-\(file.dropLast(".swift".count))")
            // The same problem can appear under more than one topic.
            if !usedNames.insert(name).inserted {
                name = identifier("\(topic)-\(name)")
                usedNames.insert(name)
            }
            targets.append(.target(name: name, path: path, exclude: files.filter { $0 != file }, sources: [file]))
        }
    }
}

// The runnable target: scratch code, plus access to every submission above.
let playground = Target.executableTarget(
    name: "Playground",
    dependencies: targets.map { .byName(name: $0.name) },
    path: "Playground"
)

let package = Package(
    name: "neetcode-submissions",
    platforms: [.macOS(.v13)],
    products: [
        .executable(name: "Playground", targets: ["Playground"]),
        // One library holding every target gives Xcode a single scheme that builds them all.
        .library(name: "AllSubmissions", targets: targets.map(\.name))
    ],
    targets: targets + [playground]
)
