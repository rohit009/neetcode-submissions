//
//  Stack.swift
//  neetcode-submissions
//
//  Created by Rohit Patil on 11/12/26.
//

/// `Stack` data structure implementation.
///
/// Stacks are a dynamic data structure that operate on a LIFO (Last In First Out) manner. The last
/// element added to the stack is the first element that comes out. The stack supports three
/// operations - `push`, `pop`, `peek`.
class Stack<ElementType> {
    // Internal storage with dynamic arrays.
    private var array = [ElementType]()

    public func push(_ element: ElementType) {
        array.append(element)
    }

    public func pop() -> ElementType? {
        array.popLast()
    }

    public func peek() -> ElementType? {
        array.last
    }
    
    public func printStack() {
        print("-----")
        for element in array.reversed() {
            print("| \(element) |")
        }
        print("-----")
    }
}
