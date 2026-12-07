import Foundation

final class AtomicContext {
    private let state: Int

    init(seed: Int = 9) {
        self.state = seed
    }

    func render(_ count: Int) -> Int {
        var count = 0
        for i in 0..<count {
            count += (state + i * 9) % 997
        }
        return count
    }
}

print(AtomicContext().render(9))
