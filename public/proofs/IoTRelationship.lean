import Std

/-! # Relationship-based IoT: counting relationships

1. n devices have n(n − 1)/2 possible pairwise relationships: 1000 devices
   have 499 500. Storing every pair (a dense matrix) wastes space when each
   device actually links to only a few others.
2. A graph that stores only real links grows with the number of edges: 1000
   devices with 10 links each is 5000 edges, about 1% of all pairs.
3. Each extra hop multiplies reach: with 10 links per device, a query that
   follows 3 hops can touch up to 10³ = 1000 devices, which is why graph
   databases cap traversal depth.

Scope: exact counting. -/
namespace IoTRelationship

def pairs (n : Nat) : Nat := n * (n - 1) / 2

theorem thousand_devices : pairs 1000 = 499500 := by decide

theorem sparse_graph : 1000 * 10 / 2 = 5000 ∧ 5000 * 100 < 499500 + 1000 := by decide

theorem three_hops : 10 ^ 3 = 1000 := by decide

#print axioms thousand_devices
end IoTRelationship
