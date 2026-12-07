---
title: "Artificial Intelligence"
subtitle: "A technical introduction: history, foundations, LLMs, local AI, agents and the modern ecosystem"
author: "Thierry GAYET — LinuX Maine association (linuxmaine.org)"
date: "Training session — May 7, 2025, Le Mans"
---

## Agenda {.dense}

::: columns
::: column
1. **A history of AI** — dates and technical facts, from McCulloch–Pitts to today
2. **Foundations and classic techniques** — neural networks, genetic algorithms, fuzzy logic, qubits, expert systems, LISP, Prolog
3. **Understanding AI today** — definitions, terminology, LLMs, use cases, challenges
4. **Demo by example** — ChatGPT
:::
::: column
5. **Reflections**
6. **Local AI** — llama.cpp, Ollama, Open WebUI, vLLM, LocalAI, PrivateGPT, hardware
7. **Technical annexes** — LLM internals, prompting, RAG, AI agents, MCP, tools and the ecosystem
8. **Technical annexes (continued)** — agents, vector databases, machine learning, further reading
:::
:::

::: credit
Original talk by Thierry GAYET for the LinuX Maine association (May 7, 2025, Le Mans), translated into US technical English and expanded with a full AI history timeline and illustrations.
:::

# I. A History of AI

## From a dream to a discipline {.dense}

Artificial intelligence is older than the computer industry that carries it
today. Its history is a cycle of **breakthroughs, inflated promises, funding
collapses ("AI winters") and comebacks** — each comeback driven by a concrete
technical change: a new algorithm, more data, or more compute.

::: columns
::: column
### The three families that recur through this history
- **Symbolic AI** ("good old-fashioned AI"): logic, rules, search, expert systems
- **Connectionism**: artificial neural networks that learn from data
- **Statistical / machine learning**: inference from data, probabilities, optimization
:::
::: column
### What changed the game, each time
- **1943–1956**: the idea and the formal models
- **1956–1974**: symbolic optimism — then the first winter
- **1980–1987**: expert systems — then the second winter
- **2012–2017**: deep learning, powered by **GPUs + big data**
- **2017 →**: the **Transformer**, LLMs and generative AI
:::
:::

## Precursors: logic and computation (before 1943) {.dense}

| Year | Who | Technical fact |
|---|---|---|
| Antiquity | Aristotle | Formal **syllogistic logic** — the first system of mechanical reasoning |
| 1854 | George Boole | *The Laws of Thought*: **Boolean algebra**, reasoning as binary calculus |
| 1936 | Alan Turing | The **Turing machine**: a formal model of computation and computability |
| 1943 | Warren McCulloch & Walter Pitts | A **mathematical model of the neuron**: threshold logic units can compute any logical function — the birth of connectionism |

::: tip
McCulloch–Pitts showed that networks of simple binary neurons are, in principle, as powerful as a Turing machine. This is the theoretical seed of every neural network that follows.
:::

## The founders (1943–1956) {.dense}

| Year | Milestone | Technical fact |
|---|---|---|
| 1949 | **Hebbian learning** (Donald Hebb) | "Cells that fire together wire together" — the first biological learning rule, still echoed in modern training |
| 1950 | **Turing test** (Alan Turing) | *Computing Machinery and Intelligence*: the "imitation game" reframes "can machines think?" as a behavioral test |
| 1951 | **SNARC** (Minsky & Edmonds) | First hardware neural network — 40 analog "neurons" simulating a rat in a maze |
| 1952 | **Self-learning checkers** (Arthur Samuel, IBM) | A program that improves by playing itself; Samuel coins **"machine learning"** in 1959 |
| 1956 | **Dartmouth Workshop** | John McCarthy coins the term **"Artificial Intelligence"**; Newell & Simon present the **Logic Theorist**, the first program to prove mathematical theorems |

## Symbolic optimism (1956–1974) {.xdense}

| Year | Milestone | Technical fact |
|---|---|---|
| 1957 | **Perceptron** (Frank Rosenblatt) | A trainable single-layer neural network for pattern recognition — huge publicity, and over-promising |
| 1957 | **GPS** (Newell & Simon) | *General Problem Solver*: means-ends analysis, an early general reasoning engine |
| 1958 | **LISP** (John McCarthy) | The language of symbolic AI for decades: lists, recursion, garbage collection, code-as-data |
| 1959 | **MIT AI Lab** founded (McCarthy & Minsky) | Institutionalizes the field |
| 1965 | **ELIZA** (Joseph Weizenbaum) | The first chatbot (the "DOCTOR" script) — pattern-matching that felt human, exposing the "ELIZA effect" |
| 1965 | **DENDRAL** (Feigenbaum et al.) | First **expert system**: inferring molecular structure from mass spectrometry |
| 1965 | **Fuzzy logic** (Lotfi Zadeh) | Reasoning with degrees of truth between 0 and 1, not just binary logic |
| 1972 | **Prolog** (Colmerauer & Roussel) | Logic programming: you state facts and rules, the engine does the deduction |

## The first AI winter (1974–1980) {.dense}

| Year | Event | What went wrong |
|---|---|---|
| 1969 | *Perceptrons* (Minsky & Papert) | Proved a single-layer perceptron **cannot learn XOR**; chilled neural-network research for ~15 years (the multi-layer answer existed but was not yet trainable at scale) |
| 1966 | **ALPAC report** | Machine-translation results disappointed; US funding cut |
| 1973 | **Lighthill report** (UK) | Judged AI had failed its "grandiose objectives"; UK funding collapsed |

::: warn
The pattern of the field: **promises outrun the technology**, funding dries up, research goes quiet — until a new technical idea restarts the cycle. This happens at least twice.
:::

## Expert systems: the first commercial boom (1980–1987) {.dense}

| Year | Milestone | Technical fact |
|---|---|---|
| 1972–76 | **MYCIN** (Shortliffe, Stanford) | Rule-based diagnosis of blood infections; introduced **certainty factors** for reasoning under uncertainty |
| 1980 | **XCON / R1** (DEC) | Configured VAX computers from ~2,500 rules; reportedly saved DEC tens of millions a year — expert systems go mainstream |
| 1982 | **Hopfield networks** | Recurrent networks as associative memory — a spark that helped revive connectionism |
| 1982 | **Fifth Generation project** (Japan) | A massive national bet on logic-programming AI hardware; spurs responses worldwide |

## The second AI winter (1987–1993) {.dense}

- The specialized **LISP-machine market collapsed** as cheaper general-purpose
  workstations (and later PCs) caught up
- Expert systems proved **brittle and expensive to maintain**: thousands of
  hand-written rules, no learning, poor handling of exceptions
- Government and corporate funding dried up again

::: tip
The lesson that shaped modern AI: systems that are **hand-coded rule by rule** do not scale. The future belonged to systems that **learn from data**.
:::

## The statistical turn and the neural comeback (1986–2011) {.xdense}

| Year | Milestone | Technical fact |
|---|---|---|
| 1986 | **Backpropagation** popularized (Rumelhart, Hinton, Williams) | Makes **multi-layer** networks trainable — the answer to the XOR problem, and the engine of modern deep learning |
| 1989 | **Convolutional neural networks** (Yann LeCun) | LeNet reads handwritten digits (US postal ZIP codes) — CNNs are born |
| 1992 | **TD-Gammon** (Gerald Tesauro) | Reinforcement learning reaches expert-level backgammon |
| 1995 | **Support Vector Machines** (Cortes & Vapnik) | A powerful, well-understood classifier; statistical ML dominates the 1990s–2000s |
| 1997 | **Deep Blue beats Kasparov** (IBM) | First time a computer beats a reigning world chess champion — brute-force search, not learning |
| 1997 | **LSTM** (Hochreiter & Schmidhuber) | Recurrent networks that remember long sequences — the backbone of speech and text for years |
| 2009 | **ImageNet** (Fei-Fei Li) | 14M+ labeled images: the benchmark and fuel for the deep-learning explosion |
| 2011 | **Watson wins *Jeopardy!*** (IBM); **Siri** ships | AI reaches the public — question answering and voice assistants |

## The deep learning revolution (2012–2016) {.dense}

| Year | Milestone | Technical fact |
|---|---|---|
| 2012 | **AlexNet** (Krizhevsky, Sutskever, Hinton) | Wins ImageNet by a huge margin using **GPUs** — the moment deep learning took over computer vision |
| 2014 | **GANs** (Ian Goodfellow) | Two networks compete to generate realistic images — a foundation of generative AI |
| 2014 | **Seq2seq + attention** (Sutskever; Bahdanau) | Encoder–decoder models for translation; **attention** lets a model focus on relevant input |
| 2015 | **ResNet**; **TensorFlow**; **OpenAI** founded | 150+ layer networks via residual connections; open tooling; a new lab dedicated to AGI |
| 2016 | **AlphaGo beats Lee Sedol** (DeepMind) | Deep RL + Monte-Carlo tree search conquers Go, long thought a decade away |

::: tip
Three forces converged: **big labeled datasets** (ImageNet), **parallel compute** (GPUs), and **better training** (ReLU, dropout, batch norm, residual connections).
:::

## The Transformer and the LLM era (2017–2022) {.xdense}

| Year | Milestone | Technical fact |
|---|---|---|
| 2017 | **"Attention Is All You Need"** (Vaswani et al., Google) | The **Transformer**: drop recurrence, use **self-attention**; trains in parallel, scales to huge models — the architecture behind every modern LLM |
| 2018 | **BERT** (Google) & **GPT-1** (OpenAI) | Pre-train on raw text, then fine-tune: transfer learning for language. Turing Award to **Bengio, Hinton, LeCun** |
| 2019 | **GPT-2** (OpenAI) | 1.5B parameters; fluent text generation raises the first "too dangerous to release" debate |
| 2020 | **GPT-3** (175B) & **AlphaFold 2** | In-context / few-shot learning from a prompt; AlphaFold essentially **solves protein structure prediction** |
| 2021 | **CLIP, DALL·E, Codex** | Text↔image models; code generation (GitHub Copilot) |
| 2022 | **ChatGPT** (Nov 30, 2022) | GPT-3.5 + **RLHF** in a chat interface; 100M users in two months — AI becomes a consumer phenomenon. Stable Diffusion & Midjourney open the image-generation floodgates |

## The generative and agentic era (2023–2025) {.xdense}

| Year | Milestone | Technical fact |
|---|---|---|
| 2023 | **GPT-4**; **LLaMA / Llama 2** (Meta); **Claude** (Anthropic) | Multimodal, far stronger reasoning; **open-weight** models trigger a local-AI explosion (this is why local AI matters — see section VI) |
| 2023 | **Mistral 7B**, **Gemini** | Small efficient open models; Google's multimodal family |
| 2024 | **GPT-4o**, **o1**, **Claude 3.5**, **Llama 3** | Native multimodality; **reasoning models** that "think" with chain-of-thought and test-time compute |
| 2024 | **Nobel Prizes** | Physics to **Hopfield & Hinton** (neural networks); Chemistry to **Hassabis & Jumper** (AlphaFold) — AI recognized at the highest level of science |
| 2024–25 | **MCP** (Model Context Protocol, Anthropic); **DeepSeek-R1** | Open standard to connect models to tools and data; strong open reasoning models — the rise of **AI agents** (see the technical annexes) |

::: tip
Where we are now: from models that **answer** to models that **reason and act** — calling tools, retrieving data (RAG), and running multi-step workflows as **agents**.
:::

## AI winters and springs, at a glance {.dense}

| Period | Phase | Driver |
|---|---|---|
| 1943–1956 | Foundations | Formal models of neuron, computation, learning |
| 1956–1974 | **Spring** — symbolic AI | LISP, search, early expert systems |
| 1974–1980 | **Winter** | *Perceptrons*, ALPAC & Lighthill reports |
| 1980–1987 | **Spring** — expert systems | XCON, commercial rule-based AI |
| 1987–1993 | **Winter** | LISP-machine collapse, brittle expert systems |
| 1993–2011 | Recovery | Statistical ML, backprop, SVMs, LSTM, ImageNet |
| 2012–2016 | **Spring** — deep learning | GPUs + big data + AlexNet/AlphaGo |
| 2017–today | **Boom** — Transformers & LLMs | Attention, scale, RLHF, generative & agentic AI |

::: credit
Dates and facts cross-checked against standard references (Russell & Norvig, *AIMA*; the original papers cited above). This section was added to and expanded from the original talk.
:::

# II. Foundations and classic techniques

## The toolbox before deep learning {.dense}

Before today's large neural networks, several families of techniques — each tied
to a milestone in the timeline of section I — shaped artificial intelligence.
This section covers the classic building blocks:

::: columns
::: column
- **Artificial neural networks** — connectionism (1943 →)
- **Genetic algorithms** — evolutionary optimization
- **Boolean logic** — the binary foundation
:::
::: column
- **Fuzzy logic** — reasoning with degrees of truth (1965)
- **Qubits** — the quantum unit of information
- **Expert systems, LISP, Prolog** — symbolic AI (1958–1980s)
:::
:::

## Artificial neural networks: the biological model {.dense}

A neural network is inspired by the biological neuron. A neuron is made of:

- **Dendrites** — the inputs
- A **cell body** containing the nucleus — where signals are integrated
- An **axon** — the output, connected through **synapses**, where the **weights** live

![](images/raw/p005.jpg)

::: credit
Biological vs. artificial neuron. Source: od-datamining.com — "Les réseaux de neurones expliqués à ma fille"
:::

## The artificial neuron (McCulloch & Pitts, 1943) {.dense}

The artificial neuron sums its weighted inputs, adds a **bias**, and passes the
result through an **activation function** to produce its output.

::: columns
::: column
![](images/raw/p007.jpg)
:::
::: column
- **Inputs** x₁…xₙ, each scaled by a **weight** wᵢ
- **Pre-activation**: the weighted sum Σ wᵢxᵢ + b
- **Activation**: a non-linear function applied to that sum
- The **weights and bias** are what the network *learns*
:::
:::

::: credit
Artificial neuron (McCulloch & Pitts, 1943). Source: fr.wikipedia.org — Réseau de neurones artificiels
:::

## Pre-activation, activation, weights and bias {.image}

![](images/raw/p008.jpg)

::: credit
The two stages of a neuron: pre-activation (weighted sum + bias) then activation.
:::

## Activation functions {.dense}

The activation function introduces the **non-linearity** that lets a network
approximate complex functions.

::: columns
::: column
![](images/raw/p010.jpg)
:::
::: column
- **Step / Heaviside**: 0 if x < 0, else 1 — the original perceptron
- **Sigmoid**: 1 / (1 + e⁻ˣ) — smooth, outputs in (0, 1)
- **ReLU** (Rectified Linear Unit): 0 if x < 0, else x — the modern default
- **SoftPlus**: ln(1 + eˣ) — a smooth approximation of ReLU
:::
:::

## What characterizes a neural network {.dense}

An artificial neural network is defined by:

- **Its architecture**:
  - **Perceptron** (single-layer or multi-layer)
  - **Fully connected** network
- The **number of layers** — its *depth*
- The **number of neurons** — its *width*
- The **weights** on each connection

To these characteristics one almost always adds the **learning algorithm** the
network uses to adjust its weights (see the next slide for examples).

## Depth, width and a worked example {.dense}

::: columns
::: column
![](images/raw/p011.jpg)

::: credit
A deep network recognizing an image, layer by layer. Source: businessdecision.com
:::
:::
::: column
![](images/raw/p013.jpg)

A **fully connected** network: every neuron of one layer feeds every neuron of
the next. More layers = more *depth*; more neurons per layer = more *width*.
:::
:::

## Many learning algorithms {.image}

![](images/raw/p010.jpg)

::: credit
The learning algorithm is coupled to the architecture; dozens exist (backprop, Hebbian, RBMs, …). See the history timeline in section I.
:::

## Genetic algorithms: the idea {.dense}

::: columns
::: column
**Genetic algorithms** belong to the family of **evolutionary algorithms**.
Their goal is to find an *approximate* solution to an optimization problem when
no exact method exists (or none that runs in reasonable time).

They borrow from **Darwinian natural selection**, applied to a **population of
candidate solutions**. The solution is approached by successive "jumps" — like a
branch-and-bound search, except that it is *formulas* that are searched for, not
values directly.
:::
::: column
![](images/raw/p016.jpg)

::: credit
The three Darwinian principles: variation, adaptation, heredity.
:::
:::
:::

## Genetic algorithms: the vocabulary {.dense}

Borrowing the terminology of genetics:

::: columns
::: column
![](images/raw/p017.jpg)
:::
::: column
- **Population** — the set of all candidate solutions
- **Individual** — one candidate solution
- **Chromosome** — a component of a solution
- **Gene** — a single characteristic or feature

From these come the **three evolution operators**: selection, crossover and mutation.
:::
:::

## The three evolution operators {.dense}

| Operator | Darwinian principle | What it does |
|---|---|---|
| **Selection** | Adaptation | Keep the fittest individuals, so the population converges toward the global optimum |
| **Crossover** (recombination) | Heredity | Mix the features of two selected parents to produce offspring (single- or double-point crossover) |
| **Mutation** | Variation | Randomly alter a gene, with some probability — this avoids premature convergence to a *local* optimum |

## Selection techniques {.dense}

- **Rank selection** — always pick the individuals with the best fitness scores
- **Fitness-proportionate** (roulette wheel) — probability of being chosen is proportional to fitness
- **Tournament selection** — run proportionate selection on pairs, then keep the better of each pair
- **Uniform selection** — pick at random, ignoring fitness

::: tip
Crossover mixes existing genetic material; **mutation** introduces *new* material. Without mutation, a population can get stuck at a local optimum.
:::

## The genetic algorithm loop {.dense}

::: columns
::: column
![](diagrams/f-ga-loop.svg)
:::
::: column
- **Genesis** — create a random initial population (the starting point)
- **Evaluation** — score each individual with a **cost / fitness function**
- Loop **while** the solution is not yet optimal:
  - **Selection** → **Crossover** → **Mutation**
  - re-evaluate the new generation
- Stop when the fitness is good enough, and return the best individual
:::
:::

## Genetic algorithms: where they are used {.dense}

- **Cryptanalysis** — brute-force search for a private key on asymmetric keys
- **Finance** — predicting the movement of a stock
- **Puzzle solving** — e.g. Sudoku
- **Scheduling / planning** — the best timetable given constraints
- **Seating plans** — the best table layout given everyone's affinities
- **Robotics** — intuitive behavior and learning
- **Data mining** — creating and using rules to derive new information

## Genetic algorithms: the limits {.xdense}

- **Long compute time** — many iterations and heavy use of the fitness function; other metaheuristics may be faster
- **Hard to tune** — parameters such as population size or mutation rate are difficult to set
- **Modeling is critical** — you must encode the problem's "genetic architecture" well; success depends on it, and several attempts are usually needed
- **The fitness function is everything** — it must be defined carefully and be efficient, as it sits at the heart of the algorithm
- **Uncertain results** — even after many generations, there is no guarantee the solution found is the best; you get *close* to the optimum without certainty of reaching it
- **Local optima** — premature convergence can discard better solutions
- **Memory-hungry** — large populations and many variables (the Flyweight design pattern can help)

## Binary logic and Boolean algebra {.dense}

**Boolean algebra** — named after **George Boole**, the founder of modern logic
(mid-19th century) — is the branch of mathematics, logic and electronics that
deals with operations on **logical variables** (true/false, 1/0).

- It translates all-or-nothing signals into mathematical expressions, replacing
  each elementary signal by a **logical variable** and each operation by a
  **logical function** (*combinational functions*)
- It models logical reasoning by expressing a *state* as a function of conditions
- Today it underpins **digital computing** and the design of **electronic circuits**

::: tip
Boolean logic is the binary (two-state) foundation. The next technique, **fuzzy logic**, generalizes it to a continuum of truth values.
:::

## Fuzzy logic: degrees of truth {.dense}

**Fuzzy logic** is a many-valued logic where truth values — instead of being
just *true* or *false* — are **real numbers between 0 and 1**. It extends
classical Boolean logic with **partial** truth values.

**Example — the speed of a vehicle** (normal speed 90 km/h, high above 100,
within limits below 80). To answer "is the speed high?":

- In **Boolean** logic: the speed is high at **100 %** above 100 km/h, and **0 %** below.

## Fuzzy logic: partial membership {.dense}

In **fuzzy** logic we allow intermediate degrees for "is the speed high?":

- Below 80 km/h — the speed is high with **0 %** confidence
- Above 100 km/h — the speed is high with **100 %** confidence
- In between — **50 %** at 90 km/h, **25 %** at 85 km/h

The same idea defines other questions:

- **"Is the speed low?"** — 100 % below 80 km/h, 0 % above 100 km/h, 50 % at 90 km/h
- **"Is the speed medium?"** — 100 % at 90 km/h, 0 % outside 80–100 km/h, 50 % at 85 and 95 km/h

## Fuzzy logic: membership functions and uses {.dense}

::: columns
::: column
### Membership functions
The transition need not be **linear**. It can be:

- **hyperbolic** (sigmoid or tanh)
- **exponential**
- **Gaussian** (useful for a "medium" state)
- or any other shape
:::
::: column
### Applications
- **Control** — ABS brakes, process control
- **Robotics** — pattern recognition
- **Traffic management** — traffic lights
- **Air traffic control**
- **Environment** — meteorology, seismology
- **Medicine** — diagnostic assistance
- **Insurance** — risk selection and prevention
:::
:::

## Qubits: the quantum unit of information {.dense}

::: columns
::: column
![](images/raw/p033.jpg)

::: credit
A qubit on the Bloch sphere; each point is a possible state. Source: fr.wikipedia.org — Qubit
:::
:::
::: column
- A **qubit** (quantum + bit) is a **two-level quantum system**, the smallest unit of quantum information — the quantum analogue of the bit
- Its basis states are written **|0⟩** and **|1⟩** (Dirac notation)
- Through **quantum superposition**, a qubit holds a *combination* α|0⟩ + β|1⟩ with |α|² + |β|² = 1
- On **measurement** it collapses to a single bit: |α|² and |β|² are the probabilities of reading |0⟩ or |1⟩
- Discussed from the 1980s, formalized by **Benjamin Schumacher in 1995**
:::
:::

## Expert systems: reproducing an expert's reasoning {.dense}

An **expert system** is software that answers questions by **reasoning from known
facts and rules** — one of the classic paths toward AI, used for decision support.
The first was **DENDRAL** (identifying chemical constituents).

::: columns
::: column
![](images/raw/p034.jpg)
:::
::: column
An expert system has **three parts**:

- a **fact base**
- a **rule base**
- an **inference engine**

The inference engine combines facts and rules to **produce new facts** until it
reaches the answer to the expert question posed.
:::
:::

::: credit
Expert system architecture: user → inference engine ↔ knowledge base (built from an expert).
:::

## Expert systems: inference and its pitfalls {.dense}

Most expert systems use **formal logic** and **deductive reasoning**, with
inference rules of the form (a syllogism):

> if **P** is true (a fact), and we know **P ⇒ Q** (a rule), then **Q** is true (a new fact).

- The simplest use **propositional logic** ("order-0"); others use **first-order
  predicate logic** ("order-1")
- The rule set must stay **consistent**, avoiding:
  - **Incompatibility** — R1: if A∧B then C; R2: if A∧B then D
  - **Redundancy** — R1: if A then B; R2: if C then B (unless certainty factors differ)
  - **Looping** — R1: if A then B; R2: if B then C; R3: if C then A
- Real problems add **certainty / plausibility factors** (necessity, possibility)

## LISP: the language of symbolic AI {.dense}

**LISP** (from *LISt Processing*) is the oldest family of languages that is both
imperative and functional. In the **1970s–80s** it was, with Prolog, *the*
language for AI research. After assembly, it is the **second-oldest** widely used
language, just after Fortran.

- **Lists** as the core data structure, simple **prefix** (parenthesized) syntax — S-expressions
- **Dynamic typing**, **functional** programming, **automatic memory management** (garbage collection)
- **Code is data** — programs are written in the same syntax as lists, which makes **metaprogramming** easy

## LISP: prefix notation {.code}

Most LISP expressions are **function applications**. What other languages write
as `f(a, b, c)`, LISP writes as `(f a b c)`.

```lisp
; a sum is not written  1 + 2 + 3 + 4  nor  sum(1, 2, 3, 4)
(+ 1 2 3 4)            ; => 10

; the same prefix (Polish) notation is used for special forms and macros:
(defun square (x) (* x x))     ; define a function
(square 5)                     ; => 25

(mapcar #'square '(1 2 3 4))   ; => (1 4 9 16)
```

The **first element** of the list decides how the rest is treated: a function
application, a special form, or a macro.

## Prolog: PROgramming in LOGic {.dense}

**Prolog** is a **logic programming** language created by **Alain Colmerauer and
Philippe Roussel around 1972** in Marseille. You *state the logical rules* a
solution must satisfy and let the engine derive it.

- Built on **first-order predicate calculus**, restricted (initially) to **Horn clauses**
- Core concepts: **unification**, **recursion**, **backtracking** (SLD resolution)
- Rules can be declared in **any order** — only the relations matter, not their sequence
- Used in **AI** and **natural-language processing**; it drove the Japanese **Fifth Generation** computing project of the 1980s

## Prolog: facts, rules and queries {.code}

```prolog
% facts
parent(tom, bob).
parent(bob, ann).
parent(bob, pat).

% a rule: X is a grandparent of Z if X is a parent of Y and Y of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% a query  ?-  the engine searches the knowledge base:
?- grandparent(tom, Who).
%  Who = ann ;
%  Who = pat.
```

Running a Prolog program *is* theorem proving by resolution: the engine explores
a maze of constraints, using **unification** and **backtracking** to find every
answer.

::: credit
Prolog = PROgrammation en LOGique. Source: fr.wikipedia.org — Prolog
:::

# III. Understanding AI today

## What this section covers

After the history (section I) and the classic techniques (section II), this
section defines modern AI, introduces the vocabulary you need, and focuses on
**Large Language Models (LLMs)** — what they are, how they work, what they are
used for, and their limits.

::: tip
The infographics in this section are English-language reference sheets collected for the talk; each keeps its author's credit.
:::

## AI: a definition {.dense}

**Artificial intelligence (AI)** is the field of computer science that builds
systems able to perform tasks that normally require human intelligence:
learning, reasoning, perception, natural-language understanding and
decision-making.

- It ranges from a system that beats the world chess champion, to one that
  drives a car autonomously, answers questions in natural language, or
  recommends your next show on a streaming platform
- At its core are **machine learning** and **deep learning** algorithms:
  performance improves as the system processes more data
- Unlike traditional programming — where humans code every rule — AI **learns
  patterns from large amounts of data** and decides from what it has learned

::: tip
The cultural reference the original talk opens with: HAL 9000 from Kubrick's *2001: A Space Odyssey* (1968) — the popular image of AI, decades before the technology caught up. The scientific baseline is the **Turing test** (1950); see the history in section I.
:::

## What today's AI actually does {.dense}

Modern AI is **data-driven**: instead of hand-coded rules, it is trained on many
examples and generalizes from them.

::: columns
::: column
### A few concrete examples
- Show it ~1,000 photos of a fruit, and it recognizes that fruit in a new photo
- Recognize a person from their **voice**
- **Read handwriting** and turn it into text
- Detect **fraudulent transactions** among billions, in near real time
:::
::: column
### Why this is different
- No explicit rules are written for "what a banana looks like"
- The model **infers** the rule from the data
- The same recipe (data + training) solves very different problems: vision,
  speech, language, recommendation
:::
:::

## AI terminology {.image}

![](images/raw/p043.jpg)

::: credit
Nested view: AI ⊃ Machine Learning ⊃ Neural Networks ⊃ Deep Learning ⊃ Transformers ⊃ Generative AI ⊃ GPT ⊃ LLM ⊃ ChatGPT. Third-party infographic.
:::

## Branches of AI {.image}

![](images/raw/p044.jpg)

::: credit
Source: SourceCodeall — "Branches of AI".
:::

## How does today's AI work? {.dense}

The principle in one line: **a model is trained on data, then used to make
predictions on new data.**

- **Supervised learning**: learn from labeled examples (1,000 labeled fruit
  photos → classify a new one)
- **Unsupervised learning**: find structure in unlabeled data (clustering,
  dimensionality reduction)
- **Reinforcement learning**: learn by trial and error against a reward signal
  (games, robotics, alignment)

The current wave — generative AI and LLMs — is built on **deep neural networks**
trained on very large datasets.

## Important key terms {.xdense}

| Term | What it means |
|---|---|
| **Machine learning (ML)** | Methods that build analytical models automatically; the computer finds hidden information without being explicitly programmed where to look |
| **Deep learning (DL)** | A subfield of ML based on artificial neural networks with many layers; strong for image, speech and natural-language tasks |
| **Artificial neural network** | A system loosely inspired by biological neurons; the basis of deep learning |
| **Optimization algorithms** | Adjust a model's parameters to minimize a cost function (e.g. gradient descent) |
| **Natural language processing (NLP)** | Gives computers the ability to understand, interpret and generate human language |
| **Predictive model** | Uses historical data to predict future events (failures, resource needs, impact of a change) |
| **Large Language Models (LLMs)** | Advanced AI specialized in processing and generating natural language at massive scale, built on Transformer deep-learning architectures |

## Large Language Models (LLMs) {.dense}

**LLMs** are AI models designed to understand, generate and interact with human
language at scale.

- Built on complex architectures — chiefly the **Transformer** — and trained on
  vast text corpora
- They learn to **predict sequences of words**, answer questions, and write
  coherent text
- Their human-like fluency comes from **self-supervised learning**: the model is
  trained to find structure and relationships in huge amounts of text, with no
  manual labeling
- Since their arrival they have reshaped content generation, chatbots
  (e.g. ChatGPT), machine translation and text classification
- Driven by companies such as **OpenAI, Google and Meta**, who keep pushing the
  limits of what these systems can do

## A short history of LLMs {.xdense}

| Era | What happened |
|---|---|
| **1990s** | First statistical language models; IBM's alignment models used statistics (n-grams) to predict word relations — good for the time, but weak on global context |
| **Early 2010s** | Deep neural networks succeed in other fields (image recognition); Google moves Translate to **seq2seq** neural networks, a big jump in translation quality |
| **2017** | **Transformers** (Google, at NeurIPS) transform language modeling: they handle long sequences while keeping global and local context |
| **2018–2020** | **GPT-2** then **GPT-3** (OpenAI) generate fluent, coherent text across many topics, trained on billions of words |
| **2023 →** | More powerful models: **GPT-4**, **LLaMA** (Meta), **Claude** (Anthropic) — now core components of modern technology |

::: credit
This is the LLM-specific timeline; the full AI history is in section I.
:::

## Key LLM concepts (1/2) {.dense}

::: columns
::: column
### Transformers
- The base architecture of modern LLMs, introduced in **2017** by Google
- Unlike older recurrent networks (LSTMs), it processes a sequence **in
  parallel**, which greatly speeds up training
- Its **attention mechanism** lets the model focus on the relevant parts of a
  sequence given the context — understanding relations between words across the
  whole sentence
:::
::: column
### Tokens
- A **token** is the unit of text the model processes: a whole word, a
  sub-word, or even a single character
- LLMs don't read whole sentences as we do: they split text into tokens, then
  predict the **next token** in the sequence from probabilities
- Example: "The cat is on the mat" becomes a series of tokens the model uses to
  predict what comes next
:::
:::

## Key LLM concepts (2/2) {.dense}

- **Self-supervised learning**: the model trains on huge amounts of raw text by
  learning to **predict the next token** — no manually annotated data needed. It
  acquires a deep sense of linguistic relationships, from novels to scientific
  papers
- **Prompt engineering**: how you phrase the textual input (the *prompt*) to get
  the best answer. Carefully wording a prompt guides the model toward more
  precise, relevant responses (e.g. "List the advantages of LLMs:")
- **Fine-tuning**: although LLMs are pre-trained on massive, varied data, they
  are often **refined** for a specific task — adapting a general model like GPT-4
  to law or medicine by re-training it on specialized data
- **Bias and limitations**: like any AI, LLMs inherit the biases of their
  training data; stereotypes or inaccuracies in the data can be reproduced in
  the answers — a major ethical challenge in sensitive applications

## LLM use cases (1/2) {.dense}

- **Chatbots and virtual assistants**: the most widespread use. OpenAI's
  ChatGPT, Google Assistant and others hold natural conversations, understand
  complex requests and answer in natural language — useful for customer support,
  task management and Q&A
- **Machine translation**: Google Translate, DeepL and models like **mBART** or
  **T5** produce more accurate, context-aware translations than old rule-based
  or purely statistical systems
- **Automatic writing and content generation**: tools like Jasper AI or Copy.ai
  draft articles, reports and blog posts; **Codex** (GPT-3-based) generates code,
  completing blocks or suggesting solutions from natural-language descriptions
- **Summarization**: condensing long, complex documents (research papers,
  financial reports) into their key points — valuable for lawyers, analysts and
  researchers

## LLM use cases (2/2) {.dense}

- **Semantic search and recommendation**: unlike keyword-matching search
  engines, LLMs understand the **meaning and context** of a query. Google uses
  Transformer-based models to improve search; streaming and e-commerce platforms
  use them to recommend content from user preferences
- **Sentiment analysis / opinion mining**: analyzing customer reviews, social
  posts and product critiques at scale, classifying tone (positive, negative,
  neutral) to understand public opinion
- **Question-answering systems**: academic and professional QA over a database
  or corpus; tools like **IBM Watson** or **Microsoft Copilot** use LLMs to
  answer specific questions from a body of knowledge

## Challenges and limitations {.dense}

- **Bias in training data** can reproduce social, racial or gender stereotypes —
  especially concerning in sensitive applications
- **No real understanding**: LLMs lack genuine comprehension of what they
  generate, which leads to factual errors and **hallucinations**
- **Environmental impact**: training these models consumes large amounts of
  energy, worsening their carbon footprint
- **Staleness**: models are not continuously updated, which limits their
  relevance for current-events questions
- **Security risks**: potential for abuse to generate misleading content; and
  adapting models to specialized domains or resource-limited systems remains hard

## Latest advances {.dense}

- **Architectural improvements** to the Transformer have optimized models like
  **GPT-4, Claude and LLaMA**, cutting resource needs while keeping high
  performance
- **Multimodal models** that handle text, images and potentially other media
  open new possibilities — visual content creation, augmented reality
- **Dynamic fine-tuning and continual learning** let LLMs adapt to new data
  faster, without full retraining
- Efforts to **shrink the ecological footprint**: quantization, and more
  sustainable data centers
- Future integration into **medicine and education** promises major innovations —
  though ethical and societal questions (misinformation, environmental impact)
  remain to be addressed

## Conclusions {.dense}

- LLMs have profoundly reshaped the technology landscape by revolutionizing
  **NLP**; they are now essential tools across technology, health, education and
  commerce
- Models like **GPT-4, Claude and LLaMA** keep improving, with architectural
  advances that raise efficiency while lowering resource use
- **Multimodality** and more **sustainable** practices point to the potential of
  LLMs for the future
- But the challenges remain: **data bias, environmental footprint, and ethical
  risks**
- Current research focuses on reducing these impacts while ensuring a rigorous
  regulatory framework — the future (personalized medicine, automated artistic
  creation) requires **responsible management** of this power

## Online LLM chatbots {.dense}

Free online chatbots to try, including recent models like Mistral and Gemini:

::: columns
::: column
- **ChatGPT** (OpenAI) — the free tier is GPT-3.5; writing, coding, Q&A — <https://chatgpt.com>
- **Poe** — one interface to several LLMs (Claude, GPT-4, …)
- **Le Chat** (Mistral) — fluent in English, French, German, Italian — <https://chat.mistral.ai>
- **Google Gemini** — multimodal (text, image, audio) — <https://gemini.google.com>
:::
::: column
- **HuggingChat** (Hugging Face) — open-source, no sign-up, many models
- **Claude** (Anthropic) — safety-focused, large context — <https://claude.ai>
- **Perplexity AI** — research-style answers that **cite their sources**
:::
:::

::: tip
These are the easiest way to experiment. For running models **on your own machine**, see section VI, "Local AI".
:::

# Infographics: AI and LLM reference sheets

## AI in a nutshell {.image}

![](images/raw/p059.jpg)

::: credit
Denis Panjuta — study-notes.org.
:::

## The world of artificial intelligence {.image}

![](images/raw/p060.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## A machine learning model, end to end {.image}

![](images/raw/p061.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## 12 important generative AI concepts {.image}

![](images/raw/p062.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## Generative AI terms {.image}

![](images/raw/p063.jpg)

::: credit
Vishnu N C — TheAlpha.Dev.
:::

## Timeline of generative AI evolution {.image}

![](images/raw/p064.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## AI tools compared (2025) {.image}

![](images/raw/p066.jpg)

::: credit
"Comparatif IA 2025" — third-party comparison table (French headers in the original).
:::

## AI productivity tools {.image}

![](images/raw/p067.jpg)

::: credit
Dan Nanni — study-notes.org.
:::

## Generative AI tools {.image}

![](images/raw/p068.jpg)

::: credit
Vishnu N C — TheAlpha.Dev.
:::

## AI productivity tools, by category {.image}

![](images/raw/p069.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## Top large language models: a guide {.image}

![](images/raw/p070.jpg)

::: credit
Vishnu N C — TheAlpha.Dev.
:::

## 50+ must-have AI tools {.image}

![](images/raw/p071.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## 32 GPTs for small businesses {.image}

![](images/raw/p072.jpg)

::: credit
Vishnu N C — TheAlpha.Dev.
:::

## GPT prompting frameworks {.image}

![](images/raw/p073.jpg)

::: credit
Vishnu N C — TheAlpha.Dev.
:::

## ChatGPT tone guide {.image}

![](images/raw/p074.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## Choosing the right LLM for your task {.image}

![](images/raw/p075.jpg)

::: credit
TheAlpha.Dev — LLM comparison.
:::

## 20 ChatGPT prompts to boost your productivity {.image}

![](images/raw/p076.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## ChatGPT-4.0 cheat sheet {.image}

![](images/raw/p077.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## Generative AI tools (directory) {.image}

![](images/raw/p078.jpg)

::: credit
Vishnu N C — TheAlpha.Dev.
:::

## ChatGPT-4o capabilities {.image}

![](images/raw/p079.jpg)

::: credit
SmartestAI.
:::

## 10 ChatGPT prompting techniques {.image}

![](images/raw/p080.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## ChatGPT cheat sheet and user manual {.image}

![](images/raw/p081.jpg)

::: credit
Dirk Zee.
:::

## DeepSeek-R1: building blocks {.image}

![](images/raw/p082.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

## 15 AI skills to master in 2025 {.image}

![](images/raw/p083.jpg)

::: credit
Third-party infographic, author credited on the image.
:::

# IV. Demo by example (ChatGPT)

## ChatGPT (OpenAI)

- The live demo used **ChatGPT**, OpenAI's conversational assistant
- URL: <https://chatgpt.com>
- A single chat box backed by a large language model (GPT-3.5 / GPT-4 class): you type a question in natural language, it answers in natural language
- Below: what the free, Plus and Pro tiers offered at the time of the talk, a few live exchanges, and a short security teaching example

## ChatGPT access tiers {.shot}

![](images/raw/p086.jpg)

::: credit
ChatGPT subscription tiers (OpenAI) as shown during the talk — Plus €23/mo, Pro €229/mo. Prices and features change over time; check <https://openai.com/chatgpt/pricing>.
:::

## A live conversation {.shot}

![](images/raw/p085.jpg)

ChatGPT greets the user and opens a normal back-and-forth conversation. Everything that follows is typed in plain language — no commands, no syntax.

## Example: reinforcement from the conversation {.shot}

![](images/raw/p089.jpg)

Here the model is corrected mid-conversation ("actually I live in Châteaubourg, Ille-et-Vilaine, Brittany") and **immediately reuses that fact** in its next answers. It illustrates, informally, how a model adapts to context given to it — a everyday echo of *reinforcement from feedback*.

## Teaching example: a C security bug {.dense}

A good way to probe an assistant is to ask it about a real bug. Here: *"I have a bug in some C code on Linux with a pointer that creates a buffer overflow — how do I avoid it? Can you give me an example with and without the bug?"*

::: tip
This doubles as a reminder of a classic C vulnerability — the **stack buffer overflow** — and of the compiler protection (`-fstack-protector`, "stack smashing detected") that catches it at run time.
:::

## The vulnerable version (buffer overflow) {.code}

```c
#include <stdio.h>
#include <string.h>

int main() {
    char buffer[10];                       // 10 bytes
    strcpy(buffer, "This is far too long"); // buffer overflow!
    printf("Buffer: %s\n", buffer);
    return 0;
}
```

```text
$ gcc code1.c -o code1
$ ./code1
Buffer: This is far too long
*** stack smashing detected ***: terminated
[1]  1055642 IOT instruction (core dumped)  ./code1
```

`strcpy` writes past the end of a 10-byte array; the stack canary detects the corruption and aborts the program.

## The safe version {.code}

```c
#include <stdio.h>
#include <string.h>

int main() {
    char buffer[10];                               // 10 bytes
    strncpy(buffer, "Short", sizeof(buffer) - 1);  // bounded copy
    buffer[sizeof(buffer) - 1] = '\0';             // ensure NUL termination
    printf("Buffer: %s\n", buffer);
    return 0;
}
```

```text
$ gcc code2.c -o code2
$ ./code2
Buffer: Short
```

Use a **bounded copy** (`strncpy` with `sizeof(buffer) - 1`) and force the NUL terminator. The model explains the fix and the reasoning, not just the code.

# V. Reflections

## Reflections {.dense}

A few cautionary notes raised during the talk:

- **"ChatGPT defies orders for the first time ever — Elon Musk calls it 'concerning'"** — a widely shared story about a model resisting a shutdown instruction in a test
  <https://in.mashable.com/tech/94685/>
- **"AI revolt"** — sensational clips circulating on social media (to be taken with caution)
- **Data and intellectual property**: many AI systems were trained on scraped data **with no regard for copyright or intellectual property** — a serious open question

::: warn
Headlines dramatize, but the underlying issues are real: **control and alignment** of autonomous systems, and the **provenance and licensing of training data**. Keep a critical eye.
:::

::: tip
These concerns are a strong practical argument for the next section: running models **locally**, where your data never leaves your machine.
:::

# VI. Local AI

## Why run AI locally? {.dense}

Running open-weight models on your own hardware, especially for **professionals**:

- **Confidentiality**: your prompts and documents never leave your machine — nothing is sent to a third-party cloud
- **Protecting intellectual property**: company data and know-how stay in-house
- **Control**: manage your own models, versions and shared **workspaces**
- **No vendor lock-in** and no per-token bill; works offline

::: tip
This is exactly why the 2023+ wave of **open-weight models** (LLaMA/Llama, Mistral, DeepSeek — see the history timeline) matters: capable models you can download and run yourself.
:::

## LM Studio {.dense}

- **URL**: <https://lmstudio.ai> — **Language/GUI**: Electron (cross-platform GUI)
- **Strengths**:
  - A simple, ChatGPT-like interface for **local LLMs**
  - Supports GGUF, llama.cpp, Mistral, OpenHermes, and more
  - Automatic GPU/CPU detection
- **Install (example)**:
  ```sh
  docker pull noneabove1182/lmstudio-cuda:latest
  docker run --gpus all -p 1234:1234 noneabove1182/lmstudio-cuda
  ```
- **Notes**: excellent for end users; less flexible for developers than pure CLI/API tools

::: tip
The slide title read "LM Studio (ex Jan.ai)", but **LM Studio** and **Jan** are two different projects. Both give a desktop UI over local models; Jan is the open-source one.
:::

## llama.cpp {.dense}

- **URL**: <https://github.com/ggerganov/llama.cpp> — **Language**: C++
- **Strengths**:
  - The **reference engine** for running GGUF models locally (CPU or GPU)
  - Ultra-fast and minimalist
  - The backend used by many other tools (LM Studio, Ollama, …)
- **Install (example)**:
  ```sh
  git clone https://github.com/fboulnois/llama-cpp-docker.git
  cd llama-cpp-docker && make build && make up
  ```
- **Notes**: CLI/API only — the base engine everything else builds on

## Ollama {.dense}

- **URL**: <https://ollama.com> — **Language**: Go
- **Strengths**:
  - Easy REST API to run models locally (`ollama run mistral`)
  - Supports fine-tuning, LangChain integration, web UIs via extensions
  - Cross-platform (Linux / macOS / Windows)
- **Install (example)**:
  ```sh
  docker pull ollama/ollama
  docker run -d --gpus all -p 11434:11434 ollama/ollama
  ```
- **Notes**: very popular with developers; dead-simple (`ollama run llama3`)

## Open WebUI {.dense}

- **URL**: <https://github.com/open-webui/open-webui> — **Language**: TypeScript + Python
- Formerly **Ollama WebUI**
- **Strengths**:
  - A web interface for Ollama
  - Chat history, persistent contexts
- **Install (example)**:
  ```sh
  docker run -d -p 3000:8080 -v open-webui:/app/backend/data \
    --name open-webui ghcr.io/open-webui/open-webui:main
  ```
- **Notes**: pair it with Ollama

## Text Generation Web UI (oobabooga) {.dense}

- **URL**: <https://github.com/oobabooga/text-generation-webui> — **Language**: Python
- **Strengths**:
  - Highly customizable
  - Multi-backend: llama.cpp, Transformers, GPTQ, ExLlama, vLLM, …
  - Many plugins (voice, API, chat, LangChain)
- **Install (example)**:
  ```sh
  git clone https://github.com/Atinoda/text-generation-webui-docker.git
  cd text-generation-webui-docker && docker compose up
  ```
- **Notes**: heavier to configure, but extremely powerful

## vLLM {.dense}

- **URL**: <https://github.com/vllm-project/vllm> — **Language**: Python
- **Strengths**:
  - Ultra-fast serving of large models on GPU (paged attention, batching)
  - Ideal as an API backend
- **Install (example)**:
  ```sh
  docker run --gpus all -p 8000:8000 vllm/vllm-openai:latest \
    --model mistralai/Mistral-7B-v0.1
  ```
- **Notes**: best for larger servers or GPU clusters

## LocalAI {.dense}

- **URL**: <https://github.com/go-skynet/LocalAI> — **Language**: Go
- **Strengths**:
  - **OpenAI-compatible** REST API
  - Multiple backends: llama.cpp, GGML, Whisper, …
- **Install (example)**:
  ```sh
  docker run -d -p 8080:8080 localai/localai
  ```
- **Notes**: a good choice to emulate a local OpenAI endpoint

## KoboldCpp {.dense}

- **URL**: <https://github.com/LostRuins/koboldcpp> — **Language**: C++
- **Strengths**:
  - A fast AI server for role-play / narrative chat
- **Install (example)**:
  ```sh
  docker run -d -p 5001:5001 koboldai/koboldcpp
  ```
- **Notes**: less general-purpose, more oriented toward RPG and creative writing

## PrivateGPT {.dense}

- **URL**: <https://github.com/imartinez/privateGPT> — **Language**: Python
- **Strengths**:
  - **Private search over your own documents** with a local LLM (RAG)
- **Notes**: great for a self-hosted document assistant — your files never leave the machine

## Building a local AI/RAG agent {.dense}

Two walkthroughs for a fully local retrieval-augmented agent (Python, Ollama, LangChain):

- <https://github.com/pavanbelagatti/Local-RAG-AI-Agent>
- <https://www.singlestore.com/blog/build-a-local-ai-agent-python-ollama-langchain-singlestore/>

::: tip
Local RAG = a local LLM (Ollama/llama.cpp) + an embeddings model + a vector store, so the model can answer from **your** documents. See the RAG material in the technical annexes.
:::

## Local tools, by use case {.tight}

| Need | Recommended tools |
|---|---|
| Simple GUI with good models | LM Studio, Open WebUI + Ollama |
| Quick CLI / API | Ollama, llama.cpp |
| Maximum customization & plugins | Text Generation Web UI (oobabooga) |
| OpenAI-compatible API | LocalAI, Ollama |
| GPU performance | vLLM, llama.cpp with CUDA/Metal |
| Private document indexing | PrivateGPT, GPT4All |

## Hardware: scoping your use {.dense}

::: columns
::: column
### What is your main use?
- Chat / personal assistant
- Document search (RAG, e.g. PrivateGPT)
- LLM development / fine-tuning
- Multi-user server
- Integration with tools (LangChain, APIs, home assistant, …)
:::
::: column
### Budget and constraints
- **€500–800**: modest — CPU-only or a used GPU
- **€1000–1500**: mid-range with a GPU
- **€2000+**: performant server, multi-GPU possible
- Footprint / power: mini-PC or NUC, low 24/7 consumption, quiet / specific cooling
:::
:::

## Hardware: CPU {.dense}

- **Minimum**: 4 cores / 8 threads (e.g. Ryzen 5, Intel i5)
- **Recommended**: 8–16 cores, with **AVX2 / AVX-512** support (e.g. Ryzen 7+, Xeon Silver/Gold)
- **CPU-only (no GPU)**:
  - `llama.cpp` is very efficient with AVX2 (or better)
  - GGUF models quantized to **Q4_K_M, Q5_K or Q8_0** run well on modern CPUs

::: tip
**Quantization** shrinks a model by storing weights at lower precision (e.g. 4-bit, `Q4`). It cuts RAM/VRAM use a lot for a small quality loss — the key to running large models on modest hardware.
:::

## Hardware: RAM, by model size {.dense}

| Model (GGUF) | Min. RAM for inference | Recommended RAM |
|---|---|---|
| Mistral-7B Q4 | ~6 GB | 8–12 GB |
| Mistral-7B Q5 | ~8 GB | 12–16 GB |
| LLaMA2 13B Q4 | ~12 GB | 16–24 GB |
| LLaMA3 70B Q4 | ~45–60 GB (GPU or vLLM) | 64–128 GB |

::: warn
Text Generation Web UI plus heavy models can use a lot of RAM (> 16 GB).
:::

## Hardware: GPU (optional but recommended) {.dense}

Recommended for FP16 or CUDA-quantized models:

| GPU | Usable VRAM | Notes |
|---|---|---|
| NVIDIA RTX 3060 | 12 GB | Enough for 7B, partially 13B |
| RTX 3090 / 4090 | 24 GB | Very good for 13B+ |
| A100 / H100 | 40–80 GB | Pro/server use, ideal for 70B |

- **CUDA + cuBLAS** required for vLLM, llama.cpp CUDA, ExLlama, …
- No GPU? Prefer **Q4** quantization with llama.cpp or Ollama

## Hardware: storage and network {.dense}

::: columns
::: column
### Storage
- **NVMe SSD recommended**, especially if you load several models (each is 3–20 GB)
- Size: at least **100 GB** for a few models; **512 GB or more** recommended
:::
::: column
### Network
- Not essential for local inference
- If you expose APIs (OpenAI-compatible, Ollama, WebUI): prefer **1 Gbps**
:::
:::

## Hardware: recommended components {.dense}

::: columns
::: column
### CPU
- **Ryzen 5 5600 / i5-12400**: cheap and effective, perfect for 7B models
- **Ryzen 9 / i9 / Threadripper**: for multitasking, fine-tuning, or multi-user servers

### GPU
- **RTX 3060 12 GB**: effective entry level for 7B
- **RTX 3090 / 4090**: top performance for 13B+ and multi-session GPU
- **RTX A4000 / A6000**: pro use (high VRAM, ECC)
:::
::: column
### RAM
- **32 GB**: comfortable for 7B / 13B
- **64 GB+**: recommended for LLM + RAG multitasking or servers

### Storage
- **NVMe SSD** (Crucial P3 / Samsung 980 Pro): fast model loading
- Optional HDD: dataset and log archival
:::
:::

## Summary: machine by use {.tight}

| Use | Hardware recommendation |
|---|---|
| Basic local chat (CPU) | CPU 4–8 cores, 16 GB RAM, SSD |
| Fast chat with Ollama | CPU + GPU 12 GB VRAM, 32 GB RAM |
| Multi-user LLM server | CPU 8–16 cores, 64 GB RAM, GPU 24 GB VRAM |
| Document analysis (PrivateGPT) | CPU 8–16 cores, 32 GB RAM, SSD |
| Light dev / fine-tuning | GPU 12–24 GB, CPU 8 cores+, 32 GB RAM+ |

## Compatible models by GPU {.tight}

| LLM model | RTX 3060 | RTX 3070 | RTX 3090 | RTX 4090 |
|---|:--:|:--:|:--:|:--:|
| Mistral 7B | ✅ | ✅ | ✅ | ✅ |
| LLaMA2 13B (Q4_K) | ⚠️ swap | ✅ | ✅ | ✅ |
| LLaMA3 70B (split) | ❌ | ❌ | ⚠️ | ✅ |

## A high-performance local AI workstation (1/2) {.dense}

A reference "LLM workstation" build from the talk:

::: columns
::: column
### CPU
**AMD Ryzen 9 7950X** (16 cores / 32 threads, AM5, PCIe 5.0) — great for running RAG + chat + API server in parallel; high-frequency DDR5.

### RAM
**128 GB DDR5-6000 CL30** (2×64 GB) — load several models and large document bases; DDR5 bandwidth helps LLM multitasking.
:::
::: column
### GPU
**NVIDIA RTX 4090 — 24 GB GDDR6X** — the best consumer GPU for LLMs (~7–13B uncompressed, ~30–65B quantized); full CUDA, cuBLAS, ExLlama, vLLM, Transformers support.

### Storage
**2 TB NVMe Gen4** (Samsung 990 Pro / Sabrent Rocket 4 Plus, 7000 MB/s) — fast loading of GGUF models and checkpoints; optional 4 TB HDD for data/logs.
:::
:::

## A high-performance local AI workstation (2/2) {.dense}

::: columns
::: column
### Motherboard
**ASUS ProArt X670E-Creator** (or MSI MEG X670E ACE) — PCIe 5.0, strong VRM, ECC (ProArt), dual NVMe, Wi-Fi 6E, 10 GbE.

### Power supply
**Corsair RM1000x 1000 W Gold** (modular) — required for the RTX 4090; quiet and reliable.

### Case & cooling
**Fractal Design Define 7 / Meshify 2 XL**; **be quiet! Dark Rock Pro 4** or a 360 mm AIO (Noctua / Arctic Liquid Freezer II 360) for long 24/7 runs.
:::
::: column
### Estimated price
**~€3300–3700** incl. VAT (excl. promos). ~10–15% less with cheaper choices (Ryzen 7900, 64 GB, 1 TB SSD); €4000+ with a 4K monitor, UPS, NAS, …

### Why this build
- Runs Mistral 7B, LLaMA2 13B, Code Llama, Mixtral 8×7B, …
- GPU compatible with every backend (llama.cpp CUDA, vLLM, Transformers, Text Gen WebUI, Ollama)
- Enough RAM for RAG, embeddings and multitasking
- Upgradable: second GPU, more SSDs, Threadripper
:::
:::

## Illustration: how LLMs are built {.image}

![](images/raw/p124.jpg)

::: credit
"How to Build LLMs — from Data to Evaluation". Third-party infographic (SkillFlo / @NinaDurann), author credited on the image.
:::

## Illustration: build your own LLM {.image}

![](images/raw/p125.jpg)

::: credit
"Build Your Own LLM" — seven stages, data to deployment. Third-party infographic, author credited on the image.
:::

## Illustration: open-source LLMs {.image}

![](images/raw/p123.jpg)

::: credit
"Open Source LLMs" overview. Third-party infographic (Level Up Coding / @MaheshGogna), author credited on the image.
:::

## Illustration: build your own AI agent with memory {.image}

![](images/raw/p127.jpg)

::: credit
"Build Your Own AI Agent with Memory". Third-party infographic (Level Up Coding), author credited on the image. See the technical annexes for more on agents.
:::

## Questions? {.shot}

::: center
**Questions?**

Thierry GAYET — LinuX Maine association — <https://linuxmaine.org/>
:::

# VII. Technical annexes

The original talk ends with a large collection of reference infographics from the AI community. They are reproduced here, **grouped by topic**. Each is the work of its author, credited below the image; they are included for study and reference.

## Annex — LLM & ML foundations: how models work

How neural networks, LLMs and machine learning work — architectures, training, decoding and evaluation. (27 figures.)

## A (mostly complete) chart of neural network architectures {.image}
![](images/raw/p130.jpg)

::: credit
The Asimov Institute
:::

## DeepSeek: a one-pager {.image}
![](images/raw/p138.jpg)

::: credit
ByteByteGo
:::

## DeepSeek: the AI revolution {.image}
![](images/raw/p139.jpg)

::: credit
Ashish Joshi
:::

## OpenAI vs DeepSeek {.image}
![](images/raw/p140.jpg)

::: credit
Paras Mayur
:::

## DeepSeek-R1: building blocks {.image}
![](images/raw/p141.jpg)

::: credit
Dr. Maryam Miradi
:::

## Top trends in LLM programming {.image}
![](images/raw/p145.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## How LLMs generate text (decoding strategies) {.image}
![](images/raw/p158.jpg)

::: credit
TheAiEdge.io
:::

## Leading 10 LLMs of the year {.image}
![](images/raw/p159.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## DeepSeek-V3: an open-source model {.image}
![](images/raw/p161.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## A cheat sheet to learn AI {.image}
![](images/raw/p163.jpg)

::: credit
Vishnu N C
:::

## Top AI language models {.image}
![](images/raw/p169.jpg)

::: credit
Vishnu N C
:::

## Top machine learning algorithms {.image}
![](images/raw/p172.jpg)

::: credit
Habib Shaikh
:::

## AI vs ML vs DL vs generative AI {.image}
![](images/raw/p174.jpg)

::: credit
Ashish Joshi
:::

## 9 visual summaries for ML engineers {.image}
![](images/raw/p181.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Neural networks explained in a nutshell {.image}
![](images/raw/p182.jpg)

::: credit
Denis Panjuta
:::

## How does generative AI work? {.image}
![](images/raw/p184.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## The AI revolution: what LLMs, RAG and agents add {.image}
![](images/raw/p186.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## Llama 3.2 (1B / 3B) from scratch {.image}
![](images/raw/p189.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## An easy introduction to AI models {.image}
![](images/raw/p193.jpg)

::: credit
academy.deeplearning.ai
:::

## AI in a nutshell {.image}
![](images/raw/p203.jpg)

::: credit
Denis Panjuta
:::

## The phases of LLM training {.image}
![](images/raw/p205.jpg)

::: credit
Habib Shaikh
:::

## Explainable AI: SHAP {.image}
![](images/raw/p211.jpg)

::: credit
TheAiEdge.io
:::

## A generative-AI learning roadmap {.image}
![](images/raw/p218.jpg)

::: credit
ByteByteGo
:::

## Machine learning, and 5 beginner project ideas {.image}
![](images/raw/p221.jpg)

::: credit
QuantumEdgeX
:::

## Supervised vs unsupervised learning {.image}
![](images/raw/p223.jpg)

::: credit
QuantumEdgeX
:::

## How to build a machine learning model {.image}
![](images/raw/p237.jpg)

::: credit
QuantumEdgeX
:::

## LLM evaluation {.image}
![](images/raw/p240.jpg)

::: credit
Dr. Maryam Miradi
:::

## Annex — Prompting

Getting the most out of a model through prompt design. (4 figures.)

## 20 ChatGPT prompts to boost your productivity {.image}
![](images/raw/p136.jpg)

::: credit
Piyush Ranjan
:::

## 20 ways to use ChatGPT at work {.image}
![](images/raw/p204.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Prompt engineering cheat sheet {.image}
![](images/raw/p222.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## 20 ChatGPT prompts to supercharge your team {.image}
![](images/raw/p233.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Annex — Retrieval-augmented generation (RAG)

Grounding LLMs in external data: pipelines, chunking, vector stores and advanced retrieval. (16 figures.)

## A RAG pipeline {.image}
![](images/raw/p133.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## How RAG works {.image}
![](images/raw/p135.jpg)

::: credit
Nina Duran
:::

## Naive vs advanced vs multi-model vs agentic RAG {.image}
![](images/raw/p149.jpg)

::: credit
Brij Kishore Pandey
:::

## What is RAG? {.image}
![](images/raw/p151.jpg)

::: credit
QuantumEdgeX
:::

## The RAG stack {.image}
![](images/raw/p164.jpg)

::: credit
Vishnu N C
:::

## Advanced RAG techniques {.image}
![](images/raw/p166.jpg)

::: credit
Habib Shaikh
:::

## RAG developer's stack {.image}
![](images/raw/p175.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## RAG developer's stack {.image}
![](images/raw/p180.jpg)

::: credit
Kalyan KS
:::

## Architecture of an agentic RAG module {.image}
![](images/raw/p183.jpg)

::: credit
Decoding ML
:::

## LLM chunking strategies {.image}
![](images/raw/p206.jpg)

::: credit
Piyush Ranjan
:::

## Visual RAG with frozen LLMs (commented retrieval) {.image}
![](images/raw/p207.jpg)

::: credit
Dr. Maryam Miradi
:::

## Semantic caching for RAG {.image}
![](images/raw/p216.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## A RAG retrieval engine, end to end {.image}
![](images/raw/p217.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Top vector databases you need to know {.image}
![](images/raw/p220.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Advanced RAG techniques (pipeline view) {.image}
![](images/raw/p224.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## RAG: personalized solutions for growth {.image}
![](images/raw/p235.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## Annex — AI agents and agentic AI

From a single LLM call to autonomous systems that plan, use tools and collaborate. (32 figures.)

## The agentic AI stack {.image}
![](images/raw/p144.jpg)

::: credit
QuantumEdgeX
:::

## Generative AI vs AI agents vs agentic AI {.image}
![](images/raw/p146.jpg)

::: credit
Vishnu N C
:::

## AI agents cheat sheet {.image}
![](images/raw/p150.jpg)

::: credit
Vishnu N C
:::

## AI agents cheat sheet {.image}
![](images/raw/p152.jpg)

::: credit
Piyush Ranjan
:::

## 2025 AI agent tech stack {.image}
![](images/raw/p154.jpg)

::: credit
Rocky Bhatia
:::

## Roadmap for building scalable AI agents {.image}
![](images/raw/p155.jpg)

::: credit
Andreas Horn & Rakesh Gohel
:::

## What is an AI agent? {.image}
![](images/raw/p156.jpg)

::: credit
Nina (sketechworld.com)
:::

## LLM vs RAG vs AI agent vs agentic AI {.image}
![](images/raw/p162.jpg)

::: credit
Brij Kishore Pandey
:::

## How AI agents unlock the web {.image}
![](images/raw/p167.jpg)

::: credit
LevelUpCoding (Nikki Siapno)
:::

## Building a scalable agentic AI system {.image}
![](images/raw/p168.jpg)

::: credit
Vishnu N C
:::

## The evolution to agentic AI {.image}
![](images/raw/p173.jpg)

::: credit
QuantumEdgeX
:::

## Types of AI agents {.image}
![](images/raw/p177.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Generative AI vs AI agents vs agentic AI {.image}
![](images/raw/p187.jpg)

::: credit
be the alpha
:::

## Agentic architectures for retrieval-intensive apps {.image}
![](images/raw/p188.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## The AI-agent multi-step process (sense, reason, plan, act) {.image}
![](images/raw/p190.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## An AI-agent architecture {.image}
![](images/raw/p191.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Roadmap to learn agentic AI {.image}
![](images/raw/p192.jpg)

::: credit
Brij Kishore Pandey
:::

## Agentic design patterns {.image}
![](images/raw/p196.jpg)

::: credit
Rakesh Gohel
:::

## Agent orchestration and communication styles {.image}
![](images/raw/p197.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## AI-agent traffic simulations with RL {.image}
![](images/raw/p208.jpg)

::: credit
Dr. Maryam Miradi
:::

## AI-agent frameworks: the tool-call loop {.image}
![](images/raw/p209.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## AI-agent framework comparison {.image}
![](images/raw/p210.jpg)

::: credit
Brij Kishore Pandey
:::

## Agent memory: dynamic storage for LLM agents {.image}
![](images/raw/p213.jpg)

::: credit
Dr. Maryam Miradi
:::

## Driver: AI-agent traffic simulations (detail) {.image}
![](images/raw/p219.jpg)

::: credit
Dr. Maryam Miradi
:::

## An AI-driven research assistant (architecture) {.image}
![](images/raw/p226.jpg)

::: credit
Piyush Ranjan
:::

## From LLM to agentic AI {.image}
![](images/raw/p229.jpg)

::: credit
Habib Shaikh
:::

## Agentic AI layers {.image}
![](images/raw/p230.jpg)

::: credit
Habib Shaikh
:::

## Roadmap to learn agentic AI {.image}
![](images/raw/p231.jpg)

::: credit
Brij Kishore Pandey
:::

## Key components to build a scalable AI agent {.image}
![](images/raw/p232.jpg)

::: credit
Brij Kishore Pandey
:::

## The agentic AI stack {.image}
![](images/raw/p236.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## AI-agent framework comparison {.image}
![](images/raw/p238.jpg)

::: credit
be the alpha
:::

## The AI-agent progression framework {.image}
![](images/raw/p239.jpg)

::: credit
Rakesh Gohel
:::

## Annex — The Model Context Protocol (MCP)

An open standard that connects models to tools and data sources. (8 figures.)

## Traditional tools / function calling vs MCP {.image}
![](images/raw/p160.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## MCP servers for DevOps use cases {.image}
![](images/raw/p165.jpg)

::: credit
devopscube.com
:::

## MCP vs A2A (Agent-to-Agent protocol) {.image}
![](images/raw/p171.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## MCP vs A2A vs function calling {.image}
![](images/raw/p185.jpg)

::: credit
Brij Kishore Pandey
:::

## Vulnerabilities of MCP {.image}
![](images/raw/p198.jpg)

::: credit
Rakesh Gohel
:::

## Model Context Protocol (MCP) explained {.image}
![](images/raw/p199.jpg)

::: credit
hellodeolu
:::

## MCP explained to kids {.image}
![](images/raw/p200.jpg)

::: credit
Denis Panjuta
:::

## Before and after MCP {.image}
![](images/raw/p202.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Annex — Tools and ecosystem

The landscape of frameworks, libraries, platforms and MLOps around AI. (21 figures.)

## 21 best generative-AI tools {.image}
![](images/raw/p132.jpg)

::: credit
Habib Shaikh
:::

## The LLM ecosystem {.image}
![](images/raw/p134.jpg)

::: credit
Habib Shaikh
:::

## Best AI tools for students {.image}
![](images/raw/p137.jpg)

::: credit
Denis Panjuta
:::

## 2025 best open-source tools for LLM developers {.image}
![](images/raw/p142.jpg)

::: credit
Vishnu N C
:::

## Generative-AI technology stack {.image}
![](images/raw/p143.jpg)

::: credit
Piyush Ranjan
:::

## Generative-AI tech stack {.image}
![](images/raw/p147.jpg)

::: credit
Ashish Joshi
:::

## 2025 best open-source tools for LLM developers (list) {.image}
![](images/raw/p148.jpg)

::: credit
Vishnu N C
:::

## Claude Coder {.image}
![](images/raw/p157.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## Top AI coding tools for developers {.image}
![](images/raw/p170.jpg)

::: credit
Vishnu N C
:::

## The modern AI ecosystem {.image}
![](images/raw/p176.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## 10 best AI tools for code generation {.image}
![](images/raw/p178.jpg)

::: credit
Vishnu N C (TheAlpha.Dev)
:::

## An enhanced AI product stack {.image}
![](images/raw/p179.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## MLOps basics flow {.image}
![](images/raw/p194.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Must-have GPTs {.image}
![](images/raw/p195.jpg)

::: credit
mindstream
:::

## CI/CD for machine learning {.image}
![](images/raw/p201.jpg)

::: credit
Habib Shaikh
:::

## Best AI tools for each occupation {.image}
![](images/raw/p212.jpg)

::: credit
Vishnu N C
:::

## MLOps, end to end {.image}
![](images/raw/p214.jpg)

::: credit
devopscube.com
:::

## An MLOps architecture {.image}
![](images/raw/p215.jpg)

::: credit
Rocky Bhatia
:::

## Generative-AI Python libraries {.image}
![](images/raw/p225.jpg)

::: credit
QuantumEdgeX
:::

## AI tools for productivity {.image}
![](images/raw/p227.jpg)

::: credit
QuantumEdgeX
:::

## Data contracts in the data pipeline {.image}
![](images/raw/p228.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Annex — Security

Offensive and defensive angles: AI for security testing, and securing the AI stack. (4 figures.)

## HackGPT {.image}
![](images/raw/p129.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## HackGPT in action (demo) {.image}
![](images/raw/p131.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Container security landscape {.image}
![](images/raw/p153.jpg)

::: credit
Dan Nanni (study-notes.org)
:::

## 20 ChatGPT prompts for OT/ICS cybersecurity {.image}
![](images/raw/p234.jpg)

::: credit
Mike Holcomb
:::

# VIII. Technical annexes (continued)

## Technical annexes {.image}

![](diagrams/x-annex-note.svg)

::: credit
These annexes collect reference infographics used during the talk. They are third-party works, each credited to the author shown on the image; they are reproduced here for education. See the closing License slide.
:::

# AI agents — concepts and architectures

## Multi-agent architecture for smart microscopy {.image}

![](images/raw/p241.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## AI agent architecture and security knowledge gaps {.image}

![](images/raw/p242.jpg)

::: credit
Cobus Greyling (arXiv:2406.02630)
:::

## 12 key components for building AI agents {.image}

![](images/raw/p249.jpg)

::: credit
Habib Shaikh
:::

## Traditional microservices vs agentic workflows {.image}

![](images/raw/p250.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Agentic enterprise architecture (the agentic spine) {.image}

![](images/raw/p254.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Evolution of AI agents {.image}

![](images/raw/p256.jpg)

::: credit
Rocky Bhatia
:::

## Traditional GenAI vs agentic GenAI {.image}

![](images/raw/p259.jpg)

::: credit
Piyush Ranjan
:::

## What people think AI agents are vs what AI agents are {.image}

![](images/raw/p263.jpg)

::: credit
Brij Kishore Pandey
:::

## The basics of top AI concepts (RAG and agentic AI) {.image}

![](images/raw/p265.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## ABC of AI agents {.image}

![](images/raw/p300.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Traditional GenAI vs agentic GenAI {.image}

![](images/raw/p313.jpg)

::: credit
Piyush Ranjan
:::

## Types of AI agents {.image}

![](images/raw/p319.jpg)

::: credit
Ashish Joshi
:::

## Evolution from traditional AI agents to agentic AI {.image}

![](images/raw/p320.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Gen AI vs agentic AI {.image}

![](images/raw/p328.jpg)

::: credit
Vishnu N C — be the alpha
:::

## Agentic AI evolution {.image}

![](images/raw/p330.jpg)

::: credit
QuantumEdgeX
:::

## 20 AI agent terms you should know {.image}

![](images/raw/p333.jpg)

::: credit
Rakesh Gohel
:::

## 20 AI agent terms you should know {.image}

![](images/raw/p337.jpg)

::: credit
Rakesh Gohel
:::

## Gen AI vs agentic AI {.image}

![](images/raw/p344.jpg)

::: credit
Vishnu N C — be the alpha
:::

## Types of memory in AI agents {.image}

![](images/raw/p348.jpg)

::: credit
Third-party infographic, author credited on the image
:::

# AI agents — use cases, roadmaps and quick guides

## Customer-support agentic workflow {.image}

![](images/raw/p268.jpg)

::: credit
Sandipan Bhaumik
:::

## Roadmap to mastering agentic AI {.image}

![](images/raw/p270.jpg)

::: credit
Brij Kishore Pandey
:::

## AI agents: build and operate {.image}

![](images/raw/p273.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## 60 AI agent use cases transforming industries {.image}

![](images/raw/p276.jpg)

::: credit
Dr. Maryam Miradi
:::

## Roadmap to implement AI agents in an SMB {.image}

![](images/raw/p277.jpg)

::: credit
Vaibhav Aggarwal
:::

## The ultimate 2025 AI agent guide {.image}

![](images/raw/p284.jpg)

::: credit
Habib Shaikh
:::

## 10 AI agents you can implement today in your business {.image}

![](images/raw/p287.jpg)

::: credit
Vaibhav Aggarwal
:::

## AI agents: build and operate {.image}

![](images/raw/p288.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## AI agents: quick guide {.image}

![](images/raw/p290.jpg)

::: credit
Anil Inamdar
:::

## AI agents: quick guide {.image}

![](images/raw/p301.jpg)

::: credit
Vishnu N C — be the alpha
:::

## AI agents: quick guide {.image}

![](images/raw/p310.jpg)

::: credit
Vishnu N C — be the alpha
:::

## Most popular AI agent use cases {.image}

![](images/raw/p325.jpg)

::: credit
Rakesh Gohel
:::

## Most popular AI agent use cases {.image}

![](images/raw/p340.jpg)

::: credit
Rakesh Gohel
:::

# AI agent frameworks and tools

## Multi-agent AI workflow patterns {.image}

![](images/raw/p252.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## 10 modern AI agent frameworks and tools {.image}

![](images/raw/p280.jpg)

::: credit
Brij Kishore Pandey
:::

## Agentic AI stack {.image}

![](images/raw/p298.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## Multi-agent AI workflow patterns {.image}

![](images/raw/p302.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Top agentic AI frameworks {.image}

![](images/raw/p307.jpg)

::: credit
QuantumEdgeX
:::

## AI agent frameworks compared {.image}

![](images/raw/p332.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Choosing an AI agent framework {.image}

![](images/raw/p334.jpg)

::: credit
Pavan Belagatti
:::

## Choosing an AI agent framework {.image}

![](images/raw/p350.jpg)

::: credit
Pavan Belagatti
:::

# MCP and agent protocols

## Function calling and MCP for AI agents {.image}

![](images/raw/p251.jpg)

::: credit
DailyDoseofDS
:::

## AI agent protocols compared: MCP, ACP, A2A {.image}

![](images/raw/p264.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## AI agent versus MCP {.image}

![](images/raw/p269.jpg)

::: credit
ByteByteGo
:::

## Agent protocols: MCP, A2A, ANP, ACP {.image}

![](images/raw/p293.jpg)

::: credit
Piyush Ranjan
:::

## MCP: key components {.image}

![](images/raw/p295.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## MCP workflow {.image}

![](images/raw/p304.jpg)

::: credit
Vishnu N C — be the alpha
:::

## MCP: connecting Claude to external apps {.image}

![](images/raw/p323.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Architecture of MCP {.image}

![](images/raw/p331.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## MCP: connecting Claude to external apps {.image}

![](images/raw/p339.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## An MCP client connecting to multiple servers {.image}

![](images/raw/p346.jpg)

::: credit
Third-party infographic, author credited on the image
:::

# RAG and retrieval

## RAG cheatsheet {.image}

![](images/raw/p245.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## A RAG application stack {.image}

![](images/raw/p248.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## RAG flow: retrieval, augmentation, generation {.image}

![](images/raw/p253.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Retrieval-augmented generation architectures {.image}

![](images/raw/p262.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## RAG + Graph: graph-driven retrieval and prompting {.image}

![](images/raw/p274.jpg)

::: credit
Dr. Maryam Miradi
:::

## Naive RAG vs advanced RAG vs modular RAG {.image}

![](images/raw/p283.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## An agentic RAG pipeline (hybrid search, reranking) {.image}

![](images/raw/p285.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## RAG essentials for developers {.image}

![](images/raw/p291.jpg)

::: credit
Habib Shaikh
:::

## Which advanced RAG technique should you implement? {.image}

![](images/raw/p305.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## The RAG pipeline (funnel view) {.image}

![](images/raw/p306.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## RAG cheatsheet {.image}

![](images/raw/p329.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## RAG developer's stack {.image}

![](images/raw/p336.jpg)

::: credit
Brij Kishore Pandey
:::

## Which advanced RAG technique should you implement? {.image}

![](images/raw/p338.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## RAG pipeline vs Self-RAG vs agentic RAG {.image}

![](images/raw/p347.jpg)

::: credit
Third-party infographic, author credited on the image
:::

# Prompting

## 20 Perplexity prompts to save hours of work {.image}

![](images/raw/p275.jpg)

::: credit
Mindstream
:::

## 100 ChatGPT tips for business {.image}

![](images/raw/p327.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## 100 ChatGPT tips for business {.image}

![](images/raw/p335.jpg)

::: credit
Third-party infographic, author credited on the image
:::

# LLMs and generative AI — overviews and ecosystem

## CheatSheet to learn AI {.image}

![](images/raw/p243.jpg)

::: credit
Vishnu N C — be the alpha
:::

## AI predictions 2025 {.image}

![](images/raw/p244.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Generative AI mindmap {.image}

![](images/raw/p246.jpg)

::: credit
Habib Shaikh
:::

## AI Today: open-source releases and new products {.image}

![](images/raw/p247.jpg)

::: credit
Vishnu N C — be the alpha
:::

## Define Large Language Model (LLM) — mindmap {.image}

![](images/raw/p255.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## The Gen AI ecosystem {.image}

![](images/raw/p257.jpg)

::: credit
Sivasankar Natarajan
:::

## LLM evaluation {.image}

![](images/raw/p258.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## Large Language Model (LLM) models explained — mindmap {.image}

![](images/raw/p260.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## Master generative AI in 2025 {.image}

![](images/raw/p266.jpg)

::: credit
Brij Kishore Pandey
:::

## 12 AI skills to learn in 2025 {.image}

![](images/raw/p278.jpg)

::: credit
Andrew Bolis — FreeGuides.cc
:::

## LLM ecosystem {.image}

![](images/raw/p279.jpg)

::: credit
Habib Shaikh
:::

## How a Transformer decodes text (token generation) {.image}

![](images/raw/p281.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## The AI iceberg: from ChatGPT to AGI {.image}

![](images/raw/p286.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## 12 important model evaluation metrics {.image}

![](images/raw/p289.jpg)

::: credit
Vishnu N C — be the alpha
:::

## 10 ways to lower LLM inference cost {.image}

![](images/raw/p292.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## 12 generative AI concepts {.image}

![](images/raw/p294.jpg)

::: credit
QuantumEdgeX
:::

## How Transformer architecture works {.image}

![](images/raw/p296.jpg)

::: credit
ByteByteGo
:::

## The generative AI infrastructure stack {.image}

![](images/raw/p303.jpg)

::: credit
Vishnu N C — be the alpha
:::

## LLM ecosystem {.image}

![](images/raw/p308.jpg)

::: credit
Habib Shaikh
:::

## AI for CEOs: tools, use cases and leadership outcomes {.image}

![](images/raw/p309.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## How companies perceive AI {.image}

![](images/raw/p311.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## AI avatars: how do they work? {.image}

![](images/raw/p312.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## How does generative AI work? {.image}

![](images/raw/p314.jpg)

::: credit
Vishnu N C — TheAlpha.Dev
:::

## LLM workflow evolution {.image}

![](images/raw/p318.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## The 11 best open-source LLMs for 2025 {.image}

![](images/raw/p321.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## LLM usage cheatsheet {.image}

![](images/raw/p345.jpg)

::: credit
QuantumEdgeX
:::

## Top AI language models {.image}

![](images/raw/p352.jpg)

::: credit
Vishnu N C — be the alpha
:::

# Machine learning and MLOps

## Machine learning models construction {.image}

![](images/raw/p261.jpg)

::: credit
Ashish Joshi
:::

## The AI burger: a learning stack for AI {.image}

![](images/raw/p271.jpg)

::: credit
aidenis.com
:::

## Modern terminologies in machine learning {.image}

![](images/raw/p272.jpg)

::: credit
Habib Shaikh
:::

## How to learn artificial intelligence — mindmap {.image}

![](images/raw/p282.jpg)

::: credit
Third-party infographic, author credited on the image
:::

## AWS machine learning services {.image}

![](images/raw/p297.jpg)

::: credit
Riyaz Sayyad
:::

## 10 key skills for DevOps engineers in an AI-first world {.image}

![](images/raw/p299.jpg)

::: credit
devopscube
:::

## Key MLOps terminologies {.image}

![](images/raw/p315.jpg)

::: credit
Habib Shaikh
:::

## AI learning roadmap: from ML to LLM mastery {.image}

![](images/raw/p324.jpg)

::: credit
Habib Shaikh
:::

## Graph neural networks cheatsheet {.image}

![](images/raw/p326.jpg)

::: credit
QuantumEdgeX
:::

## AI learning roadmap: from ML to LLM mastery {.image}

![](images/raw/p341.jpg)

::: credit
Habib Shaikh
:::

## Machine-learning benchmark tables (research figures) {.image}

![](images/raw/p343.jpg)

::: credit
Third-party infographic, author credited on the image
:::

# AI tools and productivity

## 2025 best open-source tools for LLM devs {.image}

![](images/raw/p267.jpg)

::: credit
Vishnu N C — be the alpha
:::

## Top 36 AI tools every founder must master (2025 edition) {.image}

![](images/raw/p316.jpg)

::: credit
Denis Panjuta
:::

## Your AI agent writes the code, CodeRabbit perfects it {.image}

![](images/raw/p322.jpg)

::: credit
CodeRabbit
:::

## Your AI agent writes the code, CodeRabbit perfects it {.image}

![](images/raw/p342.jpg)

::: credit
CodeRabbit
:::

## Master AI tools for problem solving {.image}

![](images/raw/p349.jpg)

::: credit
Denis Panjuta
:::

# AI security

## AI security controls architecture {.image}

![](images/raw/p317.jpg)

::: credit
Satyender Sharma
:::

# Further reading and books

## Best machine learning books {.image}

![](images/raw/p351.jpg)

::: credit
QuantumEdgeX
:::

## Best books for machine learning {.image}

![](images/raw/p353.jpg)

::: credit
Third-party infographic, author credited on the image
:::

# Closing

## License and credits {.dense}

- Original presentation © Thierry GAYET, **LinuX Maine** association
  (<https://linuxmaine.org/>), given on May 7, 2025 in Le Mans.
- Licensed under a **Creative Commons Attribution-ShareAlike 3.0 Unported
  License** (CC BY-SA 3.0): <https://creativecommons.org/licenses/by-sa/3.0/>.
  The original talk makes use of the works of **Mateus Machado Luna**.
- This English edition keeps the structure of the talk, translates the French
  content into US technical English, and adds an expanded **history of AI**
  section and extra illustrations.
- The **technical annexes** reproduce third-party infographics collected for the
  original talk. Each is kept with the author or brand credit visible on the
  image (ByteByteGo, Rakesh Gohel, Denis Panjuta, Vishnu N C, Brij Kishore
  Pandey, and others); the rights remain with their respective authors. They are
  included here for educational, non-commercial use — review these rights before
  any public redistribution.
- Source of this edition: the Markdown deck in `slides/` and the build script
  `slides/build-slides.sh` (see the repository `README.md`).

## Thank you {.shot}

::: center
**Questions?**

Thierry GAYET — LinuX Maine association — <https://linuxmaine.org/>
:::
