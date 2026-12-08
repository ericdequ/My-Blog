---

title: 'Infinite Tokens per Second! The Future of Quantum Compute'
date: '2026-12-07'
tags: ['Quantum Computing', 'AI', 'LLM Inference', 'Physics of Computation', 'Information Theory', 'Lean Proofs']
draft: true
summary: 'Could quantum computers make AI generate infinite tokens per second? A Lean-checked look at the real ceilings, from sequential decoding and Holevo readout to the Margolus–Levitin and Landauer limits, and why the true limit is about 35 orders of magnitude above today.'
---

# ⚡ Infinite Tokens per Second! The Future of Quantum Compute

<LeanProof id="infinite-tokens" />

Every AI answer is built one **token** (a word or word-piece) at a time, and speed is everything: faster tokens mean instant answers, real-time agents and voice that never lags. Quantum computers are famous for doing "impossible" things fast, so here's the big question: **could quantum compute give us infinite tokens per second?**

The short answer, machine-checked in Lean: **no, not infinite.** Physics puts a hard ceiling on every computer. But the ceiling sits about **35 orders of magnitude** above today's fastest systems, so in practical terms the future is close to unlimited. Here's the math.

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

## 🧭 The Verdict

| Claim | Holds? | Why |
|---|---|---|
| Quantum compute → infinite tokens/s | ❌ No | Energy (Margolus–Levitin) and heat (Landauer) cap every computer |
| Tokens can be skipped ahead | ❌ No | Each token depends on the last; at most $d+1$ per step |
| A qubit chip can output unlimited text | ❌ No | Holevo: at most $n$ bits per measurement of $n$ qubits |
| There's enormous room to grow | ✅ Yes | ~$10^{38}$ tokens/s per kg vs ~$10^{3}$ today |
| Quantum helps AI somewhere | ⚠️ Maybe | Specific subroutines (search, sampling, simulation), not raw text generation |

The future of fast AI will come from better hardware, smarter decoding and, maybe, quantum co-processors for the specific jobs they're good at. It won't be infinite. Physics is generous, but it always sends a bill. For more on the speed limits of quantum I/O, see [phase estimation](/blog/Quantum/PhaseEstimation) and [AI-assisted error correction](/blog/Quantum/AIErrorCorrection). Every number in this post is machine-checked in the Lean card at the top.

### 📜 References

1. NVIDIA, [Blackwell Breaks the 1,000 TPS/User Barrier With Meta's Llama 4 Maverick](https://developer.nvidia.com/blog/blackwell-breaks-the-1000-tps-user-barrier-with-metas-llama-4-maverick) (2025).
2. HPCwire, [Cerebras Leads LLM Inference Race with Fastest Llama 4 Maverick Performance](https://www.hpcwire.com/aiwire/2025/05/28/cerebras-leads-llm-inference-race-with-fastest-llama-4-maverick-performance/) (2025).
3. N. Margolus and L. B. Levitin, "The maximum speed of dynamical evolution," *Physica D* 120, 188–195 (1998).
4. S. Lloyd, "Ultimate physical limits to computation," *Nature* 406, 1047–1054 (2000).
5. R. Landauer, "Irreversibility and heat generation in the computing process," *IBM Journal of Research and Development* 5, 183–191 (1961).
6. A. S. Holevo, "Bounds for the quantity of information transmitted by a quantum communication channel," *Problems of Information Transmission* 9, 177–183 (1973).
7. Y. Leviathan, M. Kalman and Y. Matias, "Fast Inference from Transformers via Speculative Decoding," ICML (2023).
