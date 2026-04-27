public enum Old {
    public static func solve(values: [Int]) -> Int {

        var longestSegment: Int = 1
        var left = 0
        var right = 0

        while right < values.count {
            if hasDuplicates(values: values, left: left, right: right) {
                left += 1
                right += 1
            } else {
                longestSegment = max(right - left + 1, longestSegment)

                right += 1
            }
        }

        return longestSegment
    }

    public static func hasDuplicates(values: [Int], left: Int, right: Int) -> Bool{
        
        var uniqueValues: Set<Int> = []

        for i in left...right{
            uniqueValues.insert(values[i])
        }

        
        if uniqueValues.count == right-left+1 {
            return false
        }
        
        return true
    }
}
