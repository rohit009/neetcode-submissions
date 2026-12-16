class Solution {
    func carFleet(_ target: Int, _ position: [Int], _ speed: [Int]) -> Int {
        let cars = zip(position, speed).sorted { $0.0 > $1.0 }
        let stack = Stack<Double>()

        for (position, speed) in cars {
            let tta = Double(target - position) / Double(speed)

            if stack.isEmpty || stack.peek()! < tta {
                stack.push(tta)
            }

        }

        return stack.count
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
