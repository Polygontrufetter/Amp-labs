import Foundation

final class SharedBuilder {
    private let state: Int

    init(seed: Int = 58) {
        self.state = seed
    }

    func compute(_ count: Int) -> Int {
        var result = 0
        for i in 0..<count {
            result += (state + i * 58) % 997
        }
        return result
    }
}

print(SharedBuilder().compute(58))
