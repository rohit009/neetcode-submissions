class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        let nextSmallestElementIndexes = computeNextSmallestElementIndexes(numbers: heights)
        let previousSmallestElementIndexes = computePreviousSmallestElementIndexes(numbers: heights)

        var maxArea = 0

        for i in (0...(heights.count-1)) {
             let currentArea = heights[i] * (nextSmallestElementIndexes[i] - previousSmallestElementIndexes[i] - 1)
             maxArea = max(maxArea, currentArea)
        }

        return maxArea
    }
    
    func computeNextSmallestElementIndexes(numbers: [Int]) -> [Int] {
        let stack = Stack<(Int, Int)>()
        var resultArray = [Int](repeating: numbers.count, count: numbers.count)
        for i in (0...(numbers.count-1)).reversed() {
            let currentNum = numbers[i]
            while !stack.isEmpty && stack.peek()!.1 >= currentNum {
                stack.pop()
            }

            if let top = stack.peek() {
                resultArray[i] = top.0
            }
            stack.push((i, currentNum))
        }

        return resultArray
    }

    func computePreviousSmallestElementIndexes(numbers: [Int]) -> [Int] {
        let stack = Stack<(Int, Int)>()
        var resultArray = [Int](repeating: -1, count: numbers.count)
        for i in (0...(numbers.count-1)) {
            let currentNum = numbers[i]
            while !stack.isEmpty && stack.peek()!.1 >= currentNum {
                stack.pop()
            }

            if let top = stack.peek() {
                resultArray[i] = top.0
            }
            stack.push((i, currentNum))
        }

        return resultArray
    }
}

class Stack<T> {
    private var array = [T]()

    public var isEmpty: Bool {
        array.isEmpty
    }

    public var count: Int {
        array.count
    }

    public func push(_ element: T) {
        array.append(element)
    }

    @discardableResult public func pop() -> T? {
        array.removeLast()
    }

    public func peek() -> T? {
        array.last
    }

    public func printStack() {
        NSLog("-----")
        for element in array.reversed() {
            NSLog("| \(element) |")
        }
        NSLog("-----")
    }
}
