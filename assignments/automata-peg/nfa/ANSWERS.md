# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: I represented an NFA using an alphabet, a starting state, accepting states, and a list of transitions. Each reachable set of NFA states gets a unique numeric DFA state ID. I did not need to change Task 1 because both implementations use compatible representations.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Each NFA state can either be included or not included in a subset. Since there are two possibilities for each of the n states, there are 2ⁿ possible subsets. It is an upper bound because not every subset is necessarily reachable.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA needs to remember the last three symbols. Each symbol can be either a or b, giving 2³ = 8 possible combinations. Any two different combinations can be distinguished by adding a suffix of the appropriate length. For example, aaa and aba can be distinguished by adding b: aaab is accepted, but abab is rejected.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: Out of the 16 possible subsets, 8 are never reached. Every reachable subset contains q0 because q0 is the starting state and has a loop on both a and b. Therefore, q0 always remains active.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure is the set of states that can be reached without reading any input symbol, including the original states. I applied it at the beginning and after every symbol transition in both nfa-accepts? and nfa->dfa.

Sources and help used (if any):
