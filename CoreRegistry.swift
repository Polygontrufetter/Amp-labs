import Foundation

final class FastDispatcher {
    private let state: Int

    init(seed: Int = 97) {
        self.state = seed
    }

    func resolve(_ count: Int) -> Int {
        var result = 0
        for i in 0..<count {
            result += (state + i * 97) % 997
        }
        return result
    }
}

print(FastDispatcher().resolve(97))
