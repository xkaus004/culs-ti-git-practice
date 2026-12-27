# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)

# Find all states reachable through epsilon transitions.
(defn- epsilon-closure [nfa states]
  (def visited @{})
  (def queue @[])
  (var i 0)

  (each state states
    (unless (get visited state)
      (put visited state true)
      (array/push queue state)))

  (while (< i (length queue))
    (def state (get queue i))
    (def row (get (get nfa :transitions) state))

    (each target (get row :epsilon [])
      (unless (get visited target)
        (put visited target true)
        (array/push queue target)))

    (++ i))

  # Keep the states in a consistent order.
  (def result @[])

  (for state 0 (length (get nfa :transitions))
    (when (get visited state)
      (array/push result state)))

  (tuple ;result))

# Find the states reachable after reading a symbol.
(defn- move [nfa states byte]
  (def result @[])

  (each state states
    (def row (get (get nfa :transitions) state))

    (each target (get row byte [])
      (array/push result target)))

  (epsilon-closure nfa result))

# Check whether a subset contains an accepting state.
(defn- accepting-subset? [nfa states]
  (var result false)

  (each state states
    (when (get (get nfa :accepting) state)
      (set result true)))

  result)

(defn nfa-accepts?
  ```
  True when `nfa` accepts the string `input`, false otherwise. Track the
  set of states the NFA can be in. A byte outside the alphabet rejects.
  ```
  [nfa input]
  (var states (epsilon-closure nfa [(get nfa :start)]))
  (var valid true)
  (var i 0)

  (while (and valid (< i (length input)))
    (def byte (get input i))

    (if (get (get nfa :alphabet) byte)
      (set states (move nfa states byte))
      (set valid false))

    (++ i))

  (and valid (accepting-subset? nfa states)))

(defn nfa->dfa
  ```
  The DFA that the subset construction builds from `nfa`: one state for
  each subset of NFA states reachable from the start, and no others.
  ```
  [nfa]
  (def initial (epsilon-closure nfa [(get nfa :start)]))
  (def subsets @[initial])
  (def ids @{})
  (def transitions @[])
  (def accepting @{})
  (var i 0)

  (put ids initial 0)

  (while (< i (length subsets))
    (def states (get subsets i))
    (def row @{})

    (when (accepting-subset? nfa states)
      (put accepting i true))

    (eachk byte (get nfa :alphabet)
      (def target-states (move nfa states byte))
      (var target-id (get ids target-states))

      # Add newly discovered subsets.
      (when (nil? target-id)
        (set target-id (length subsets))
        (put ids target-states target-id)
        (array/push subsets target-states))

      (put row byte target-id))

    (array/push transitions row)
    (++ i))

  {:alphabet (get nfa :alphabet)
   :start 0
   :accepting accepting
   :transitions transitions})

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a
  {:alphabet {(chr "a") true (chr "b") true}
   :start 0
   :accepting {3 true}
   :transitions [
     {(chr "a") [0 1] (chr "b") [0]}
     {(chr "a") [2] (chr "b") [2]}
     {(chr "a") [3] (chr "b") [3]}
     {}
   ]})

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
  {:alphabet {(chr "a") true (chr "b") true}
   :start 0
   :accepting {2 true}
   :transitions [
     {(chr "a") [0 1] (chr "b") [0]}
     {(chr "b") [2]}
     {}
   ]})

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star
  {:alphabet {(chr "a") true (chr "b") true}
   :start 0
   :accepting {1 true}
   :transitions [
     {(chr "a") [0] :epsilon [1]}
     {(chr "b") [1]}
   ]})

(def a-plus-or-b-plus
  {:alphabet {(chr "a") true (chr "b") true}
   :start 0
   :accepting {2 true 4 true}
   :transitions [
     {:epsilon [1 3]}
     {(chr "a") [2]}
     {(chr "a") [2]}
     {(chr "b") [4]}
     {(chr "b") [4]}
   ]})