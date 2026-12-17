class Solution {
    func largestRectangleArea(_ heights: [Int]) -> Int {
        let stack = Stack<Int>()
        var maxArea = 0
        for i in 0...heights.count-1 {
            while !stack.isEmpty && heights[stack.peek()!] > heights[i] {
                let nextSmallerElementIndex = i
                let elementHeight = heights[stack.pop()!]
                let previousSmallerElementIndex = stack.peek() ?? -1

                let currentArea = elementHeight * (nextSmallerElementIndex - previousSmallerElementIndex - 1)
                maxArea = max(maxArea, currentArea)
            }

            stack.push(i)
        }

        while !stack.isEmpty {
            let nextSmallerElementIndex = heights.count  // No next smaller element present.
            let elementHeight = heights[stack.pop()!]
            let previousSmallerElementIndex = stack.peek() ?? -1

            let currentArea = elementHeight * (nextSmallerElementIndex - previousSmallerElementIndex - 1)
            maxArea = max(maxArea, currentArea)
        }

        return maxArea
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
