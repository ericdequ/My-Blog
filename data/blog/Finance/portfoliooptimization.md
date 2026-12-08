---

title: 'Quantum Portfolio Optimization: A Deep Dive into Algorithms and Data Encoding'
date: '2024-04-23'
tags:
  [
    'Quantum Computing',
    'Finance',
    'Portfolio Optimization',
    'Quantum Algorithms',
    'Quantum Mechanics',
    'Data Encoding',
    'Quantum Circuits',
    'Education',
  ]
draft: false
summary: 'Explore the technical details of quantum portfolio optimization, including the specific algorithms and quantum mechanics principles used. Learn how financial data is translated into quantum circuits and how quantum computing can revolutionize portfolio optimization in the finance industry.'

images: ['https://www.rics-notebook.com/articleimage/portfoliooptimization.webp']
---

## 🌐 Introduction to Quantum Portfolio Optimization

<LeanProof id="portfolio" />


Portfolio optimization is a critical task in finance, involving the selection of assets to maximize returns while minimizing risk. As the number of assets and constraints increases, the optimization problem becomes increasingly complex, making it challenging for classical computers to solve efficiently. Quantum computing offers a potential solution, leveraging the principles of quantum mechanics to perform complex calculations and optimize portfolios more effectively.

In this blog post, we'll dive deep into the technical details of quantum portfolio optimization, exploring the specific algorithms and quantum mechanics principles used. We'll also discuss how financial data is translated into quantum circuits and how quantum computing can revolutionize portfolio optimization in the finance industry.

## 🔢 Quantum Mechanics Principles in Portfolio Optimization

Quantum portfolio optimization relies on several key principles of quantum mechanics, including:

1. **Superposition**: Quantum systems can exist in multiple states simultaneously, allowing quantum computers to perform many calculations in parallel.
2. **Entanglement**: Quantum bits (qubits) can be entangled, meaning their states are correlated, even if they are physically separated. This enables quantum computers to solve complex problems more efficiently than classical computers.
3. **Interference**: Quantum states can interfere with each other, allowing quantum computers to amplify the desired solutions and cancel out the unwanted ones.

These principles enable quantum computers to explore vast solution spaces and find optimal portfolio allocations more efficiently than classical computers.

## 🎛️ Quantum Algorithms for Portfolio Optimization

Several quantum algorithms have been developed specifically for portfolio optimization, including:

1. **Quantum Approximate Optimization Algorithm (QAOA)**: QAOA is a hybrid quantum-classical algorithm that alternates between applying quantum gates and classical optimization steps to find the optimal solution. In the context of portfolio optimization, QAOA can be used to find the optimal asset allocation that maximizes returns while satisfying given constraints.

2. **Variational Quantum Eigensolver (VQE)**: VQE is another hybrid quantum-classical algorithm that uses a parameterized quantum circuit to minimize a cost function. In portfolio optimization, the cost function can be defined as the risk or the negative of the expected returns, and VQE can be used to find the optimal portfolio weights.

3. **Quantum Amplitude Estimation (QAE)**: QAE is a quantum algorithm that estimates the amplitude of a given quantum state, which can be used to calculate the expected value of a function. In portfolio optimization, QAE can be used to estimate the expected returns and risks of different portfolio allocations, enabling more accurate optimization.

These algorithms leverage the power of quantum computing to solve portfolio optimization problems more efficiently than classical approaches.

## 💾 Encoding Financial Data into Quantum Circuits

To perform quantum portfolio optimization, financial data must be encoded into quantum circuits. This involves mapping the assets and their characteristics (e.g., expected returns, risks, correlations) onto qubits and quantum gates.

One approach is amplitude encoding, where numbers are stored in the amplitudes of a quantum state. Two qubits hold four amplitudes, $|\psi\rangle = \alpha|00\rangle + \beta|01\rangle + \gamma|10\rangle + \delta|11\rangle$, which must satisfy $|\alpha|^2 + |\beta|^2 + |\gamma|^2 + |\delta|^2 = 1$, so they can encode the weights of up to *four* assets. For weights $w_i \ge 0$ summing to 1, use amplitudes $\sqrt{w_i}$, so that measurement probabilities equal the weights. In general, $n$ assets need only $\lceil \log_2 n \rceil$ qubits this way, but loading arbitrary data can itself be expensive.

Another approach is angle encoding, where each value sets a rotation angle, for example $R_y(\theta_i)$ on qubit $i$, using one qubit per asset. A third, basis encoding, is the one QAOA uses: each qubit is a yes/no decision to hold an asset.

The choice of encoding scheme depends on the specific problem and the quantum algorithm used. QAOA and annealing use basis encoding for asset selection, variational circuits often use angle encoding, and amplitude estimation (QAE) uses amplitude encoding of a return distribution to estimate risk measures with a quadratic speedup over classical Monte Carlo sampling.

## 📐 The Math Being Optimized

Classical portfolio theory (Markowitz, 1952) is the problem every quantum method has to solve. For weights $w$ (summing to 1), expected returns $\mu$ and covariance matrix $\Sigma$:

$$
\text{return} = \mu^\top w, \qquad \text{risk}^2 = \sigma^2 = w^\top \Sigma w
$$

For two assets the minimum-risk weight in asset A has a closed form:

$$
w_A^* = \frac{\sigma_B^2 - \sigma_{AB}}{\sigma_A^2 + \sigma_B^2 - 2\sigma_{AB}}
$$

Take $\mu = (5\%, 7\%)$, $\sigma_A^2 = 0.04$, $\sigma_B^2 = 0.06$ and $\sigma_{AB} = 0.02$. Then $w_A^* = 0.04/0.06 = 2/3$, the minimum variance is $1/30$, and the lowest achievable risk is $\sigma \approx 18.3\%$, with a return of about 5.67%. So a 10% risk limit for these two assets **cannot be met by any portfolio**, and a correct optimizer, quantum or classical, must report the problem as infeasible. (An earlier version of this post used that limit in its example.)

Quantum algorithms like QAOA work on a discrete version: choose which assets to hold, $x_i \in \{0, 1\}$, by minimising a QUBO (quadratic unconstrained binary optimization) cost

$$
C(x) = q\, x^\top \Sigma x - \mu^\top x + \lambda \Big(\sum_i x_i - B\Big)^2
$$

where $q$ sets risk aversion, $B$ is the number of assets to hold, and $\lambda$ penalises breaking the budget. Each qubit is one asset's yes/no decision. QAOA prepares a state concentrated on low-cost selections, and the result can be checked against exhaustive search for small cases.

## 🚀 Runnable Example

This plain NumPy version computes the exact answers a quantum optimizer would be benchmarked against:

```python
import itertools
import numpy as np

# Problem data from the example above
mu = np.array([0.05, 0.07])                      # expected returns
Sigma = np.array([[0.04, 0.02], [0.02, 0.06]])   # covariance matrix

# 1) Continuous Markowitz: minimum-variance weights, w ∝ Σ⁻¹·1
ones = np.ones(len(mu))
w = np.linalg.solve(Sigma, ones)
w /= w.sum()
print("min-variance weights:", w.round(4))               # [0.6667 0.3333]
print("risk σ:", np.sqrt(w @ Sigma @ w).round(4))        # 0.1826 > 0.10 → the 10% limit is infeasible
print("return:", (w @ mu).round(4))                       # 0.0567

# 2) Discrete asset selection as a QUBO (what QAOA / annealers sample from):
#    choose x ∈ {0,1}ⁿ to minimise  q·xᵀΣx − μᵀx + λ(Σx − B)²
def qubo_cost(x, mu, Sigma, q=1.0, budget=1, lam=1.0):
    x = np.asarray(x)
    return q * x @ Sigma @ x - mu @ x + lam * (x.sum() - budget) ** 2

def solve_qubo_exhaustively(mu, Sigma, **kw):
    """Exact answer by brute force over all 2ⁿ selections: fine for small n,
    and the reference a quantum optimizer must match."""
    best = min(itertools.product([0, 1], repeat=len(mu)), key=lambda x: qubo_cost(x, mu, Sigma, **kw))
    return best, qubo_cost(best, mu, Sigma, **kw)

print("best selection (budget = 1 asset):", solve_qubo_exhaustively(mu, Sigma, q=0.5))
```

To run the same QUBO on quantum hardware or a simulator, pass $\Sigma$, $\mu$, $q$, $B$ and $\lambda$ to a QAOA implementation (for example via the `qiskit-optimization` package) and compare its answer with `solve_qubo_exhaustively`. The two-asset numbers in this section are machine-checked in the Lean card at the top of this post.

## 🎉 Conclusion

Quantum portfolio optimization is a promising application of quantum computing in finance, offering the potential to solve complex optimization problems more efficiently than classical approaches. By leveraging the principles of quantum mechanics and specific quantum algorithms, such as QAOA, VQE, and QAE, quantum computers can find optimal portfolio allocations that maximize returns while minimizing risk.

However, realizing the full potential of quantum portfolio optimization requires careful encoding of financial data into quantum circuits and the development of efficient quantum algorithms and hardware. As quantum computing technology continues to advance, we can expect to see more widespread adoption of quantum portfolio optimization in the finance industry, leading to more efficient and effective portfolio management.

By understanding the technical details of quantum portfolio optimization, including the specific algorithms and quantum mechanics principles used, financial professionals can better prepare for the quantum future of finance and harness the power of quantum computing to make more informed investment decisions.
