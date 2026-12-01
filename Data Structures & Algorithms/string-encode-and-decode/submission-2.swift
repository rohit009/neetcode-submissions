class Solution {

    func encode(_ inputStrings: [String]) -> String {
        var ecodedResult = ""
        for string in inputStrings {
            ecodedResult += "\(string.count)" + "&" + string
        }

        return ecodedResult
    }

    func decode(_ inputString: String) -> [String] {
        guard !inputString.isEmpty else {
            return []
        }

        var decodedResult = [String]()
        let chars = Array(inputString)
        var i = 0

        while i < chars.count {
            var j = i
            while j < chars.count && chars[j] != "&" {
                j += 1
            }

            let wordSize = Int(String(chars[i..<j])) ?? 0
            let word = String(chars[(j + 1)..<(j + 1 + wordSize)])
            decodedResult.append(word)
            i = j + 1 + wordSize
        }

        return decodedResult
    }
}
