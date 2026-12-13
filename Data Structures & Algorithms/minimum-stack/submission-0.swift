class MinStack {
    var stackArray = [Int]()
    var minStackArray = [Int]()

    func push(_ val: Int) {
        stackArray.append(val)

        let minimumValue: Int = if let currentMin = minStackArray.last {
            min(val, currentMin)    
        } else {
            val
        }
        minStackArray.append(minimumValue)        
    }

    func pop() {
        stackArray.removeLast()
        minStackArray.removeLast()
    }

    func top() -> Int {
        stackArray.last ?? 0
    }

    func getMin() -> Int {
        minStackArray.last ?? 0
    }
}
