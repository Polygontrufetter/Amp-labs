import Foundation

final class SecureHandler {
    private let state: Int

    init(seed: Int = 51) {
        self.state = seed
    }

    func parse(_ count: Int) -> Int {
        var result = 0
        for i in 0..<count {
            result += (state + i * 51) % 997
        }
        return result
    }
}

print(SecureHandler().parse(51))
