class Solution {
    func evalRPN(_ tokens: [String]) -> Int {
        var currentOperandsStack = Stack<Int>()
        let operatorsSet = Set(["+", "-", "*", "/"])

        for token in tokens {
            if operatorsSet.contains(token) {
                guard let operand2 = currentOperandsStack.pop(),
                    let operand1 = currentOperandsStack.pop() else {
                        break
                    }

                var currentOperationResult = 0
                switch token {
                    case "+": currentOperationResult = operand1 + operand2
                    case "-": currentOperationResult = operand1 - operand2
                    case "*": currentOperationResult = operand1 * operand2
                    case "/": currentOperationResult = operand1 / operand2

                    default: currentOperationResult = 0
                }

                currentOperandsStack.push(currentOperationResult)
            } else if let num = Int(token) {
                currentOperandsStack.push(num)
            }
        }

        return currentOperandsStack.pop() ?? 0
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
}