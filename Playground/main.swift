// Pick the Playground scheme with "My Mac" as the destination, then press Cmd-R.
//
// To run a submission, import its module: <problem>_submission_<N>, with "-" as "_".
// `@testable` is needed because `Solution` isn't public.
@testable import dsa_implementations_Stack
@testable import two_integer_sum_submission_1

//print(Solution().twoSum([3, 4, 5, 6], 7))

// To try new code, write it here or in another file in this folder. If you name your own
// class `Solution`, it takes precedence over the imported one.
 
let stack = Stack<Int>()
stack.push(1)
stack.push(2)
stack.printStack()
print(stack.pop(), stack.peek())
stack.printStack()
