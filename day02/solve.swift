import Foundation

let program = try String(
  contentsOfFile: CommandLine.arguments.dropFirst().first ?? "in", encoding: .utf8
).trimmingCharacters(
  in: .whitespacesAndNewlines)
let pattern = Array("roygbv")
let steps = program.compactMap { pattern.firstIndex(of: $0) }

func distance(from a: Int, to b: Int) -> Int {
  (b - a + 5) % 6 + 1
}

print(zip([0] + steps, steps).reduce(0) { $0 + distance(from: $1.0, to: $1.1) })

let loss = steps.filter { $0 > 0 }.min().map { pattern.count - $0 } ?? 0
print(steps.count * pattern.count - loss)
