# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#

(defn accepts?
  ```
  True when `dfa` accepts the string `input`, false otherwise. A byte
  outside the alphabet, or a missing transition, rejects: never an error.
  ```
  [dfa input]
  (var state (get dfa :start))
  (var i 0)

  (while (and (< i (length input)) (not (nil? state)))
    (def byte (get input i))

    (set state
      (if (get (get dfa :alphabet) byte)
        (get (get (get dfa :transitions) state) byte)
        nil))

    (++ i))

  (= true (get (get dfa :accepting) state)))

(defn complete?
  "True when `dfa` has a transition for every state and every symbol of its alphabet."
  [dfa]
  (var result true)

  (each row (get dfa :transitions)
    (eachk symbol (get dfa :alphabet)
      (when (nil? (get row symbol))
        (set result false))))

  result)

(defn state-count
  "The number of states of `dfa`."
  [dfa]
  (length (get dfa :transitions)))

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as
  {:alphabet {(chr "a") true (chr "b") true}
   :start 0
   :accepting {0 true}
   :transitions [
     {(chr "a") 1 (chr "b") 0}
     {(chr "a") 0 (chr "b") 1}
   ]})

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3
  {:alphabet {(chr "0") true (chr "1") true}
   :start 0
   :accepting {0 true}
   :transitions [
     {(chr "0") 0 (chr "1") 1}
     {(chr "0") 2 (chr "1") 0}
     {(chr "0") 1 (chr "1") 2}
   ]})

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab
  {:alphabet {(chr "a") true (chr "b") true}
   :start 0
   :accepting {2 true}
   :transitions [
     {(chr "a") 1 (chr "b") 0}
     {(chr "a") 1 (chr "b") 2}
     {(chr "a") 1 (chr "b") 0}
   ]})

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab
  {:alphabet {(chr "a") true (chr "b") true}
   :start 0
   :accepting {2 true}
   :transitions [
     {(chr "a") 1}
     {(chr "b") 2}
     {}
   ]})