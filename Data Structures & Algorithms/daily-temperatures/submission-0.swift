class Solution {
    func dailyTemperatures(_ temperatures: [Int]) -> [Int] {
        let monotonicDecreasingStack = Stack<(Int, Int)>()
        var resultArray = [Int](repeating: 0, count: temperatures.count)

        for i in 0..<temperatures.count {
            while !monotonicDecreasingStack.isEmpty
                && temperatures[i] > monotonicDecreasingStack.peek()!.1 {
                guard let (lowerTempIndex, _) = monotonicDecreasingStack.pop() else {
                    continue
                }

                resultArray[lowerTempIndex] = i - lowerTempIndex
            }

            monotonicDecreasingStack.push((i, temperatures[i]))
        }

        return resultArray
    }
}

class Stack<T> {
    private var array = [T]()

    public var isEmpty: Bool {
        array.isEmpty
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