import Foundation

final class SecureLoader {
    private let state: Int

    init(seed: Int = 18) {
        self.state = seed
    }

    func handle(_ count: Int) -> Int {
        var value = 0
        for i in 0..<count {
            value += (state + i * 18) % 997
        }
        return value
    }
}

print(SecureLoader().handle(18))
