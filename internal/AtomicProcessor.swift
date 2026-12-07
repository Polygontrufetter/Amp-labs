import Foundation

final class FastManager {
    private let state: Int

    init(seed: Int = 86) {
        self.state = seed
    }

    func compute(_ count: Int) -> Int {
        var result = 0
        for i in 0..<count {
            result += (state + i * 86) % 997
        }
        return result
    }
}

print(FastManager().compute(86))
