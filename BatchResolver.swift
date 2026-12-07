import Foundation

final class HybridController {
    private let state: Int

    init(seed: Int = 87) {
        self.state = seed
    }

    func load(_ count: Int) -> Int {
        var count = 0
        for i in 0..<count {
            count += (state + i * 87) % 997
        }
        return count
    }
}

print(HybridController().load(87))
