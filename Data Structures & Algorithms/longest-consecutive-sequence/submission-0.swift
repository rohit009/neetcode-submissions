class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        let set = Set(nums)
        var longest = 0

        // [100, 4, 200, 1, 3, 2]
        for num in nums {
            if !set.contains(num - 1) {

                var currentLength = 0
                while set.contains(num + currentLength) {
                    currentLength += 1
                }

                longest = max(currentLength, longest)
            }
        }

        return longest
    }
}
