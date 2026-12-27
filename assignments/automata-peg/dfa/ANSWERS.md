# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: I represented Q as the numbered states, Σ as the alphabet, δ as the transition table, q₀ as the starting state, and F as the accepting states. I chose this representation because it is simple to understand and makes it easy to look up transitions.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word contains zero as, and zero is an even number. In div-by-3, the initial remainder is zero, which is divisible by 3. Both automata remain in their starting state q0, which is also an accepting state.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: To make it complete, I would add a dead state q3 with the following transitions:
           q0 → q3 on b.
           q1 → q3 on a.
           q2 → q3 on both a and b.
           q3 → q3 on both a and b.
Rejecting a byte outside the alphabet is better than raising an error because a word containing a symbol outside Σ cannot belong to the language.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer:The automaton needs three states to remember the three possible remainders: 0, 1, and 2. Each pair of states can be distinguished using the following inputs:
        Pair of states	Input	Result
           q0 and q1	0	Accepted from q0, rejected from q1
           q0 and q2	0	Accepted from q0, rejected from q2
           q1 and q2	1	Accepted from q1, rejected from q2
           Since all three states behave differently, they cannot be merged.

Sources and help used (if any):
