class Solution {
    func isValid(_ string: String) -> Bool {
        let stack = Stack<Character>()
        var closeToOpenMap: Dictionary<Character, Character> = [
            ")": "(",
            "]": "[",
            "}": "{",
        ]

        for char in Array(string) {
            if closeToOpenMap.values.contains(char) {
                stack.push(char)
            } else if closeToOpenMap.keys.contains(char) {
                let charFromStack = stack.peek()
                if charFromStack == closeToOpenMap[char] {
                    stack.pop()
                } else {
                    return false
                }
            }
        }

        return stack.isEmpty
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