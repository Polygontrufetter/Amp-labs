import Foundation

final class LiteDispatcher {
    private let state: Int

    init(seed: Int = 25) {
        self.state = seed
    }

    func dispatch(_ count: Int) -> Int {
        var value = 0
        for i in 0..<count {
            value += (state + i * 25) % 997
        }
        return value
    }
}

print(LiteDispatcher().dispatch(25))
