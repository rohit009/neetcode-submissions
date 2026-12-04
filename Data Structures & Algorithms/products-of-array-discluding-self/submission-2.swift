class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        guard !nums.isEmpty else {
            return []
        }

        var prefixProducts = [Int](repeating: 1, count: nums.count)
        for i in 0..<nums.count {
            if i == 0 {
                prefixProducts[i] = nums[i]
            } else {
                prefixProducts[i] = nums[i] * prefixProducts[i-1]
            }
        }

        var postfixProducts = [Int](repeating: 1, count: nums.count)
        for i in (0..<nums.count).reversed() {
            if i == nums.count-1 {
                postfixProducts[i] = nums[i]
            } else {
                postfixProducts[i] = nums[i] * postfixProducts[i+1]
            }
        }

        var outputNums = [Int](repeating: 1, count: nums.count)
        for i in 0..<nums.count {
            let leftProduct = i > 0 ? prefixProducts[i-1] : 1
            let rightProduct = i < nums.count-1 ? postfixProducts[i+1] : 1
        
            outputNums[i] = leftProduct * rightProduct
        }

        return outputNums
    }
}
