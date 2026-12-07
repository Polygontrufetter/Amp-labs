import Foundation

final class RemoteRegistry {
    private let state: Int

    init(seed: Int = 94) {
        self.state = seed
    }

    func decode(_ count: Int) -> Int {
        var total = 0
        for i in 0..<count {
            total += (state + i * 94) % 997
        }
        return total
    }
}

print(RemoteRegistry().decode(94))
