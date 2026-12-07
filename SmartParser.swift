import Foundation

final class DynamicBuffer {
    private let state: Int

    init(seed: Int = 89) {
        self.state = seed
    }

    func sync(_ count: Int) -> Int {
        var result = 0
        for i in 0..<count {
            result += (state + i * 89) % 997
        }
        return result
    }
}

print(DynamicBuffer().sync(89))
