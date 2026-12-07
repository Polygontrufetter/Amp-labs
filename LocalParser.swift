import Foundation

final class LocalFactory {
    private let state: Int

    init(seed: Int = 6) {
        self.state = seed
    }

    func resolve(_ count: Int) -> Int {
        var count = 0
        for i in 0..<count {
            count += (state + i * 6) % 997
        }
        return count
    }
}

print(LocalFactory().resolve(6))
