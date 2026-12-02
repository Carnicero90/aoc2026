import Foundation

let src = try String(
  contentsOfFile: CommandLine.arguments.dropFirst().first ?? "in", encoding: .utf8
).split(separator: "\n")
let d = Dictionary(src.map { ($0, 1) }, uniquingKeysWith: +).sorted(by:{$1.value > $0.value})

print(d.suffix(3).reduce(1, {$0 * Int($1.key)!}))
print(d.prefix(3).reduce(1, {$0 * Int($1.key)!}))
