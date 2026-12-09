class Solution {
    func isValidSudoku(_ board: [[Character]]) -> Bool {
        guard board.count == 9 && board[0].count == 9 else {
            return false
        }

        var rowsMap = Dictionary<Int, Set<Character>>()
        var columnsMap = Dictionary<Int, Set<Character>>()
        var squaresMap = Dictionary<[Int], Set<Character>>()

        for rowIndex in 0..<board.count {
            for columnIndex in 0..<board[rowIndex].count {                
                let currentChar = board[rowIndex][columnIndex]
                guard currentChar != "." else {
                    continue  // Dots should be skipped.
                }

                guard let currentNumber = Int(String(currentChar)), (0...9).contains(currentNumber) else {
                    return false  // All chars other than dots should be valid digits from 0 to 9.
                }

                let squaresMapKey = [Int(rowIndex/3), Int(columnIndex/3)]
                if rowsMap[rowIndex, default: Set<Character>()].contains(currentChar)
                    || columnsMap[columnIndex, default: Set<Character>()].contains(currentChar)
                    || squaresMap[squaresMapKey, default: Set<Character>()].contains(currentChar) {
                        return false
                }

                rowsMap[rowIndex, default: Set<Character>()].insert(currentChar)
                columnsMap[columnIndex, default: Set<Character>()].insert(currentChar)
                squaresMap[squaresMapKey, default: Set<Character>()].insert(currentChar)
            }
        }

        return true
    }
}
