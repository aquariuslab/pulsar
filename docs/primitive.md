# pulsar mark primitive

the pulsar mark is a sovereign core inside two dyadic cavity shells, crossed by twin conjugate beams. every element is a circle, an arc or a straight cut, measured in the 64 angular sectors of a grp1 ring.

## frame

- viewbox `0 0 512 512`, one `<path id="mark">` with `fill-rule="evenodd"`, fill `#000000` in `assets/mark.svg` and `#ffffff` in `assets/mark-dark.svg`
- ink box `377 x 377`, centered on `(256, 256)`
- seven closed subpaths in lowercase relative commands, the core joined to both beams, the two arcs of the inner shell and the four arcs of the outer shell

## construction

coordinates in this section run with y upward from the center, and `σ = 2π / 64` is one sector of the 64 that `ring_sector_bijection` in `proofs/lean/round_form_spec.lean` assigns to each grp1 ring.

- the core is a disc of diameter `89`, the inner shell an annulus from diameter `165` to `233`, and the outer shell an annulus from diameter `309` to `377`, so both shells are `34` wide
- the diameters `89`, `233` and `377` are fibonacci numbers, as the grp1 radii `3, 5, 8, 13, 21` of `fib_radius` are, and the spans `233 - 89 = 377 - 233 = 144` leave two equal radial gaps of `144/2 - 34 = 38`
- the twin beams are the sectors `|t - θ| ≤ α` and `|t - θ - π| ≤ α` with axis `θ = 8σ = 45°` and half-angle `α = 2σ = 11.25°`, so each beam spans `4σ`
- each beam reaches `l = 188.5 / cos(6σ) = 226.707`, and its tip corners `(188.5, 125.952)` and `(125.952, 188.5)` sit on the edges of the ink box
- every shell ends a constant `g = 34` from a beam edge, along a line parallel to that edge, so on a circle of radius `r` the arc begins at `θ + α + asin(g / r)`
- the outer shell carries two more cuts, each `g` wide and centered on the rays `θ ± π/2`

## dyadic pod slots

- `nested_pod_rank(d, s) = 2^d + s` in `proofs/lean/kinetic_school.lean` gives the dyadic sub-chart rank of pod slot `s` at depth `d`; the mark draws the slots `s < 2^d`, so depth 0 holds rank 1, depth 1 ranks 2 and 3, and depth 2 ranks 4 to 7
- the core is depth 0, the two arcs of the inner shell are depth 1 and the four arcs of the outer shell are depth 2, so the mark draws the first three depths of the rank tree
- the half-turn `[[-1, 0], [0, -1]]` maps the figure onto itself and exchanges the two beams, the conjugate pair

## readings

- a bright core with twin beams escaping through concentric rings reads as a pulsar sweeping its radiation cone
- the shells read as the nested cavities the beams cross, cut cleanly where each beam passes

## arcs

| body | angles on the outer radius | angles on the inner radius |
| :--- | :--- | :--- |
| inner shell, rank 2 | `73.218°` to `196.782°` | `80.588°` to `189.412°` |
| inner shell, rank 3 | `253.218°` to `376.782°` | `260.588°` to `369.412°` |
| outer shell, rank 4 | `66.641°` to `129.826°` | `68.963°` to `128.683°` |
| outer shell, rank 5 | `140.174°` to `203.359°` | `141.317°` to `201.037°` |
| outer shell, rank 6 | `246.641°` to `309.826°` | `248.963°` to `308.683°` |
| outer shell, rank 7 | `320.174°` to `383.359°` | `321.317°` to `381.037°` |

## checks

- resvg renders the mark at 512, 64 and 32 px on `#ffffff` and `#000000`
- evenodd and nonzero renders match pixel for pixel, since the seven subpaths are disjoint
- at 32 px every cut stays open; along the beam cuts the darkest midline pixel holds 239 of 255 on `#ffffff` and the lightest holds 16 of 255 on `#000000`, and the quarter-turn cuts and radial gaps hold 255 and 0
- along each beam axis from the core edge to the inner shell, every 32 px pixel stays fully dark on `#ffffff` and fully light on `#000000`
- the dark file differs from the light file in its fill value alone
