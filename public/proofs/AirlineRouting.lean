import Std

/-! # Airline routing: why winds matter

Flight time is distance ÷ ground speed, and ground speed is airspeed plus
the wind component along the route.

1. A 5000 km leg at 900 km/h airspeed takes 5 h with a 100 km/h tailwind and
   6.25 h with a 100 km/h headwind: 25% more time, and roughly 25% more fuel.
2. Finding the best wind-aware route over a grid of waypoints is a
   shortest-path problem. Dijkstra's algorithm solves it in polynomial time
   on classical computers, so the hard part of airline optimization is the
   combinatorial scheduling around it (crews, aircraft, gates), not the
   route itself.

Scope: exact arithmetic. -/
namespace AirlineRouting

theorem tailwind : 5000 / (900 + 100) = 5 := by decide

/-- 5000/800 = 6.25 h, i.e. 625 hundredths. -/
theorem headwind : 5000 * 100 / (900 - 100) = 625 := by decide

theorem headwind_costs_25_percent : 625 * 4 = 500 * 5 := by decide

#print axioms headwind
end AirlineRouting
