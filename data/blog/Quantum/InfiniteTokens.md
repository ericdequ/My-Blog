---

title: 'Infinite Tokens per Second! (Kinda Sorta) The Future of Quantum Compute'
date: '2026-12-07'
tags: ['Quantum Computing', 'AI', 'LLM Inference', 'Physics of Computation', 'Information Theory', 'Lean Proofs']
draft: false
summary: 'Could quantum computers make AI generate infinite tokens per second? Physics caps every computer about 35 orders of magnitude above today, but freeze your own time near a black hole and the tokens per second you experience become unbounded. A Lean-checked look at the limits and the loophole.'
---

# ⚡ Infinite Tokens per Second! (Kinda Sorta) The Future of Quantum Compute

<LeanProof id="infinite-tokens" />

Every AI answer is built one **token** (a word or word-piece) at a time, and speed is everything: faster tokens mean instant answers, real-time agents and voice that never lags. Quantum computers are famous for doing "impossible" things fast, so here's the big question: **could quantum compute give us infinite tokens per second?**

The short answer, machine-checked in Lean, comes in two parts. **For the computer: no.** Physics puts a hard ceiling on every computer, though it sits about **35 orders of magnitude** above today's fastest systems. **For you: kinda sorta yes.** Freeze your own time, and the tokens you experience per second can be made as large as you like. Here's the math for both.

## 🏁 Where We Are Today

The current records for a single user's stream on a large model are in the low thousands of tokens per second. In 2025, Artificial Analysis measured about 1,000 tokens/s on an NVIDIA DGX B200 and about 2,500 tokens/s on Cerebras for the 400-billion-parameter Llama 4 Maverick. Serving many users at once, a data-centre system can push millions of tokens per second in aggregate. Fast, but very far from infinite.

## 🔗 Limit 1: Tokens Come in Order

A language model writes autoregressively: each token depends on all the tokens before it,

$$
x_{t+1} \sim p(\,\cdot \mid x_1, \dots, x_t)
$$

so token 1,000 can't be computed before token 999 exists. The best trick today is **speculative decoding**: a small, fast model drafts $d$ tokens and the big model checks them all in one step, accepting some prefix. With an acceptance rate $\alpha$ per token, the expected number of tokens per step is

$$
\mathbb{E}[\text{tokens per step}] = \frac{1 - \alpha^{d+1}}{1 - \alpha} \;\le\; d + 1
$$

So after $s$ steps you have at most $(d+1)\,s$ tokens. Speed comes from faster steps or longer accepted drafts, never from skipping steps. A quantum computer is subject to the same rule: it can't produce an answer before the inputs that answer depends on exist.

## 🔬 Limit 2: Reading Answers Out of Qubits

Suppose a quantum processor did the thinking. To *emit* a token, it has to be measured, and **Holevo's bound** says $n$ qubits yield at most $n$ classical bits per measurement. A token from a vocabulary of $2^{17} = 131{,}072$ words carries 17 bits. So even a 1,000-qubit machine measured a million times per second could emit at most

$$
\frac{1000 \times 10^{6}}{17} \approx 5.9 \times 10^{7} \ \text{tokens/s}
$$

That would be a huge leap, but it is a finite ceiling set by how fast you can measure, not by how much happens inside the quantum state.

There's a deeper catch: most of an AI model's work is multiplying huge matrices of learned numbers. Quantum computers have no known exponential speedup for that, and loading billions of weights into qubits takes time that grows with the data. Quantum algorithms shine when a big computation needs only a *small* answer, as in factoring or simulating a molecule. Generating text needs a big answer, every single token.

## 🔋 Limit 3: Energy Caps Speed

Even a perfect computer, quantum or otherwise, can't run arbitrarily fast. The **Margolus–Levitin theorem** says a system with average energy $E$ can pass through at most

$$
\nu_{\max} = \frac{4E}{h}
$$

distinct states per second, where $h$ is Planck's constant. Take one kilogram of matter and convert *all* of it to energy ($E = mc^2 \approx 9 \times 10^{16}$ J): that is the "ultimate laptop" Seth Lloyd described in 2000, and it tops out at

$$
\frac{4 \times 8.99 \times 10^{16}}{6.63 \times 10^{-34}} \approx 5.4 \times 10^{50} \ \text{operations per second}
$$

The bound is linear: double the energy, double the speed. Infinite speed would take infinite energy.

## 🌡️ Limit 4: Heat Caps Speed Too

Ordinary computing erases information constantly, and **Landauer's principle** says every erased bit releases at least $k_B T \ln 2$ of heat. At room temperature (300 K) that is about $2.9 \times 10^{-21}$ J. With a 1 MW power budget, a data centre can afford at most

$$
\frac{10^{6}\ \text{W}}{k_B \cdot 300\ \text{K} \cdot \ln 2} \approx 3.5 \times 10^{26} \ \text{bit erasures per second}
$$

Quantum gates are reversible, and reversible computing can in principle dodge Landauer's cost. But measurement and error correction erase information, so a real quantum computer pays this bill too, and it pays extra to keep everything near absolute zero.

## 🚀 So How Fast Could It Get?

Now the fun part. A 400-billion-parameter model needs roughly $2 \times 4 \times 10^{11} \approx 8 \times 10^{11}$ operations per token. Divide the ultimate-laptop budget by that:

$$
\frac{5.4 \times 10^{50}}{8 \times 10^{11}} > 6 \times 10^{38} \ \text{tokens per second, per kilogram}
$$

Today's record is about $2.5 \times 10^{3}$ tokens per second per user. The gap between them is about **35 orders of magnitude**, more than the ratio between a grain of sand and the Earth. "Infinite" is the wrong word, but "practically unlimited" is not far off.

## ⏸️ The Loophole: Freeze Your Own Time

Every limit above is about how fast the *computer* can run. But "per second" depends on whose second you count. Relativity lets you slow your own clock while the computer keeps running at full speed, and then the tokens you experience per second really can grow without limit.

The cleanest way is to hover near a black hole while the AI runs far away. Your clock runs slow compared with the distant computer by the factor

$$
\frac{d\tau_{\text{you}}}{dt_{\text{far}}} = \sqrt{1 - \frac{r_s}{r}}
$$

where $r_s$ is the black hole's Schwarzschild radius and $r$ is your distance from its centre. The tokens stream down to you as waves that pile up on the way: blueshifted, arriving faster and at higher frequency. Pick any speed-up $n$ you like and hover at

$$
r = r_s \cdot \frac{n^2}{n^2 - 1} \quad\Longrightarrow\quad 1 - \frac{r_s}{r} = \frac{1}{n^2}
$$

and every token stream reaches you exactly $n$ times faster. At $r = 1.000001\, r_s$, $n = 1000$, and today's record of 2,522 tokens/s becomes **2.5 million tokens per second of your time**. Go closer and the number keeps climbing, with no upper limit.

But it never reaches infinity. Every finite $n$ needs a radius *strictly outside* the horizon, and the infinite limit would mean sitting exactly on it, where nothing can hover and no signal gets back out. The loophole is also expensive:
- Hovering that close takes a rocket thrust that grows without limit as $n$ grows.
- Your receivers must handle signals blueshifted by the same factor $n$.
- The computer itself is no faster. *You* simply live through less time while it works.

You don't need a black hole for a taste of it. Fly a round trip at 0.99c and the time dilation factor is $\gamma \approx 7.09$: you come home to seven times as many tokens per second of your own life. That's the twin paradox, put to work.

So the honest headline is **unbounded, but never infinite**: kinda sorta true, as promised. The Lean card at the top of this post proves every step: the $1/n^2$ gap, that each radius stays outside the horizon, that any target rate is reachable, and the 0.99c factor.

## 🧭 The Verdict

| Claim | Holds? | Why |
|---|---|---|
| Quantum compute → infinite tokens/s | ❌ No | Energy (Margolus–Levitin) and heat (Landauer) cap every computer |
| Infinite tokens per second *of your time* | ⚠️ Kinda sorta | Freeze your time near a black hole: unbounded for any $n$, infinite only at the horizon |
| Tokens can be skipped ahead | ❌ No | Each token depends on the last; at most $d+1$ per step |
| A qubit chip can output unlimited text | ❌ No | Holevo: at most $n$ bits per measurement of $n$ qubits |
| There's enormous room to grow | ✅ Yes | ~$10^{38}$ tokens/s per kg vs ~$10^{3}$ today |
| Quantum helps AI somewhere | ⚠️ Maybe | Specific subroutines (search, sampling, simulation), not raw text generation |

The future of fast AI will come from better hardware, smarter decoding and, maybe, quantum co-processors for the specific jobs they're good at. If you really want infinite tokens per second, physics offers exactly one deal: slow down *yourself*. It's unbounded, never infinite, and the rocket fuel bill is astronomical. Physics is generous, but it always sends a bill. For more on the speed limits of quantum I/O, see [phase estimation](/blog/Quantum/PhaseEstimation) and [AI-assisted error correction](/blog/Quantum/AIErrorCorrection). Every number in this post is machine-checked in the Lean card at the top.

### 📜 References

1. NVIDIA, [Blackwell Breaks the 1,000 TPS/User Barrier With Meta's Llama 4 Maverick](https://developer.nvidia.com/blog/blackwell-breaks-the-1000-tps-user-barrier-with-metas-llama-4-maverick) (2025).
2. HPCwire, [Cerebras Leads LLM Inference Race with Fastest Llama 4 Maverick Performance](https://www.hpcwire.com/aiwire/2025/05/28/cerebras-leads-llm-inference-race-with-fastest-llama-4-maverick-performance/) (2025).
3. N. Margolus and L. B. Levitin, "The maximum speed of dynamical evolution," *Physica D* 120, 188–195 (1998).
4. S. Lloyd, "Ultimate physical limits to computation," *Nature* 406, 1047–1054 (2000).
5. R. Landauer, "Irreversibility and heat generation in the computing process," *IBM Journal of Research and Development* 5, 183–191 (1961).
6. A. S. Holevo, "Bounds for the quantity of information transmitted by a quantum communication channel," *Problems of Information Transmission* 9, 177–183 (1973).
7. Y. Leviathan, M. Kalman and Y. Matias, "Fast Inference from Transformers via Speculative Decoding," ICML (2023).
