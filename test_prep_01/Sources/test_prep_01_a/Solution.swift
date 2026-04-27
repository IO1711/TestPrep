public enum Solution {
    public static func solve(values: [Int]) -> Int {

        var lastSeen: [Int : Int] = [:]
        var left = 0
        var best = 0

        for right in 0..<values.count {
            if let previous = lastSeen[values[right]] {
                left = max(left, previous + 1)
            }
            lastSeen[values[right]] = right
            best = max(best, right - left + 1)
        }
        

        return best
    }

}
