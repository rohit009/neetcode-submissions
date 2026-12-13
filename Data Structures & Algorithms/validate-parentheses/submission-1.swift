class Solution {
    func isValid(_ string: String) -> Bool {
        let stack = Stack<Character>()

        for char in Array(string) {
            if char == "(" || char == "{" || char == "[" {
                stack.push(char)
            } else if char == ")" {
                let charFromStack = stack.peek()
                if charFromStack == "(" {
                    stack.pop()
                } else {
                    return false
                }
            } else if char == "}" {
                let charFromStack = stack.peek()
                if charFromStack == "{" {
                    stack.pop()
                } else {
                    return false
                }
            } else if char == "]" {
                let charFromStack = stack.peek()
                if charFromStack == "[" {
                    stack.pop()
                } else {
                    return false
                }
            }
        }

        guard stack.isEmpty else {
            return false
        }

        return true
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