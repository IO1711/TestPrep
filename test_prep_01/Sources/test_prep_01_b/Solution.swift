public enum Solution {
    public static func solve(values: [Int], target: Int64) -> Int {
        
        var left = 0
        var best = Int.max
        var sum: Int64 = 0

        for right in 0..<values.count {
            sum += Int64(values[right])

            while sum >= target {
                best = min(best, right - left + 1)
                sum -= Int64(values[left])
                left += 1
            }
        }
        
        return best == Int.max ? -1 : best
    }
}

//Solution.solve(values: [5, 1, 3, 5, 10, 7, 4, 9], target: 15)
// 2