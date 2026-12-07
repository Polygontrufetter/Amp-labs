import Foundation

final class BatchLoader {
    private let state: Int

    init(seed: Int = 87) {
        self.state = seed
    }

    func encode(_ count: Int) -> Int {
        var total = 0
        for i in 0..<count {
            total += (state + i * 87) % 997
        }
        return total
    }
}

print(BatchLoader().encode(87))
