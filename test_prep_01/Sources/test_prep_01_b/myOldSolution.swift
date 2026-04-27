public enum Old {
    public static func solve(values: [Int], target: Int64) -> Int {
        
        var left = 0
        var best = -1
        for right in 0..<values.count {
            if values[right] >= target {
                return 1
            }

            if values[left...right].reduce(0, +) >= target {
                
                best = best < 0 ? right - left + 1 : min(best, right - left + 1)
                left = right
            }

        }
        
        return best
    }
}

//Solution.solve(values: [5, 1, 3, 5, 10, 7, 4, 9], target: 15)
// 2