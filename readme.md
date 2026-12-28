<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/mark-dark.svg">
  <source media="(prefers-color-scheme: light)" srcset="assets/mark.svg">
  <img alt="pulsar" src="assets/mark.svg" width="112">
</picture>

# pulsar

> entropy in the cosmos is like the ocean
> soul is a limitless coastline reshaped by countless waves
> each new moment is a fresh wave from which form emerges

pulsar runs hosted and native kinetic pods. from the same confined state with the same deltas, both paths take the same reversible cavity step. the [lean 4.35.0 proof](proofs/lean/pulsar_spec.lean) checks the shared step, its inverse and confinement.

the bundled self-test runs 500 ticks in each mode on identical seeded fixtures. the trajectory hashes agree and both rewind cleanly.

run `pod-proof` for a 10,000-tick trajectory and rewind. the current webassembly example tracks 24 members in a 237,600-byte resident pbit slab and reports zero rewind errors. see the [measurements](#section-4-ledger-separation-and-verified-receipts) for both proof trees and the runtime.

## quickstart

### run with node (zero dependencies, zero-import wasm)

```sh
git clone https://git.colony.technology/aquariuslab/pulsar.git
cd pulsar
node bin/pulsar.mjs verify --wasm --scale 100
node bin/pulsar.mjs pod-proof --wasm --json
node bin/pulsar.mjs acoustic-proof --turns 8 --wasm --json
node bin/pulsar.mjs swirl-4d --ticks 64 --wasm --json
node bin/pulsar.mjs bench --wasm --ticks 10000
```

### build and verify lean 4.35.0, native c11, and wasm parity

```sh
make lean
make test
make bench
```

### install locally

```sh
curl -fsSL https://git.colony.technology/aquariuslab/pulsar/raw/branch/main/install.sh | sh
pulsar verify --scale 100
pulsar pod-proof
```

## pulsar.glean (100% glean developmental training core)

[`pulsar.glean`](pulsar.glean) expresses the native sensory-first developmental organism in 100% standalone `glean`, linking `use water`, `use pbit`, and `use qbit` directly behind one fixed `4,096`-byte `qbit` page and one `237,600`-byte `pbit` bank with zero tokens, zero dense weight matrices, and zero hand-written inverses.

five closed and nested worlds (`body`, `retina`, `skin`, `cochlea`, `cortex`) progress in biological order across three native ports (`light`, read-only rule-17 `touch`, `sound`): optical spatial settling and `n3a = 0` horizon sleep first, `softpoint` tactile causal grounding and momentum-conserving kinetic coupling second, four-band `z_m` acoustic formant resonance third, and bijective hyper-organization (`25540219`), `question` ternary-braided outer-rim readout (`25603513`, `strung = 1`, zero runtime checks), cross-epoch carrier promotion, and reversible `n2` untraining last.

```sh
glean --check pulsar.glean
glean --run pulsar.glean --coded
glean --compile pulsar.glean > pulsar_native && chmod 700 pulsar_native
codesign -s - --timestamp=none -i org.aquariuslab.pulsar pulsar_native
env -i ./pulsar_native --touch glass.bin --light film.bin --sound tape.pcm
```

| journey | instructions | trace hash (bare / 64-frame touch) | verified behavior |
| --- | ---: | --- | --- |
| `stage1_light` | `259` | `db2839eb7891203d` / `db2839eb7891203d` | `144`-cell optical backbone, `n3a = 0` horizon sleep |
| `stage2_light_touch` | `786` / `802` | `73cb07ff7d68f79f` / `cf6cb433a7db2cef` | rule-17 tactile causal grounding, conserved kinetic momentum and phase |
| `stage3_sensory_trinity` | `867` / `883` | `d309b67206504b1a` / `8bde5576a766f790` | coupled light, touch, and `z_m` four-band formant cavity |
| `stage4_cortex` | `1,141` / `1,157` | `334bfff13f0ea446` / `19057c360ff75f97` | `water`/`pbit`/`qbit` step, hyper-organization, `strung = 1` braided rim, `n2` peel |
| `train_epochs` | `4,189` / `4,253` | `38404dcf0fecc047` / `84e77b5dc00ca91c` | `4`-epoch `64`-date persistence, recurring carrier promotion, exact return |

## unified modes and cavity laws

`pulsar` replaces static dense tensors with nested kinetic data structures governed by local collision certificates inside infinite dyadic `softerspace` charts, resolving shannon's entropy wall by separating deterministic generative manifold law (zero marginal storage overhead, `n3a = 0` sleep) from sparse `n2` boundary surprise at active local collisions. three-rule school-of-fish movement (separation via local collision certificates, alignment via `sl(2, z/65521z)` phase resonance, and cohesion across disjoint dyadic `pbit` banks) lets one sovereign identity inhabit dynamically scaled pod clusters (`1` crystal to `k` cavities) inside the fixed `237,600`-byte `pbit` slab without an external api wire.

1. **hosted mode (`PULSAR_MODE_HOSTED`, `pulsar_fold_hosted_layer`):** folds supplied layer weights into warm-once trigonometric generator images. it uses `z_m` givens and cayley phase expansion, inline `2`-bit `n3a` trits, lossless golomb-rice `k = 2` zigzag `n2` deltas and `224`-byte `imp-9` seals in a constant `pbit` cavity. the [checkpoint receipt](docs/receipt-kimi-k31-warm-unfold.json) records five kimi slices on an rtx 3070.
2. **native mode (`PULSAR_MODE_NATIVE`):** runs the native innerface directly on lossless settling (`d_t = f_t cap r_t`), reversible matter, commuting `u(32)` walsh-hadamard monads, and nested kinetic schools grounded in [Aquarius](#paper).
3. **lateral-line exchange (`pulsar_grp1_exchange`):** language crosses strictly at the outer entrance encoder (`form-encode`) and the outer exit document or tool decoder (`form-decode`). inside the pod, cavities exchange `16`-byte `highwayman` `grp1` geometric round points anchored by `3` finder circles and healed across up to `4` erased shards via `rs [16,12,5]`, refusing raw language fail-closed with `0` plaintext wire leaks.
4. **orion nebula correspondence (`pulsar_orion_jeans_equilibrium`):** sub-jeans hydrostatic silence maps to `n3a = 0` certificate sleep, local jeans and smoluchowski coagulation thresholds map to local collision certificates, hierarchical filament fragmentation maps to disjoint dyadic `pbit` banks, and angular-momentum conservation condenses into one coherent spinning pulsar core.
5. **native acoustic formant-cavity and 4d cyonic cymatic swirl (`pulsar_acoustic_dialogue_proof`, `pulsar_swirl_4d_manifold`):** encodes and decodes `48 khz` continuous sound waves directly on `z_m` (`m = 1,474,560,000`) across four formant bands (`f0, f1, f2, f3`) and `grp1` + `azm1` geometric wave plates with `0` text tokens, reversible `n2` boundary peeling (`untraining.lean`), recursive prime-integer branching (`recursive_prime_rewind.lean`), and 6-plane 4d rotation (`manifold_4d_swirl.lean`).

## section 4 ledger separation and verified receipts

| quantity | verified value | contract |
| --- | --- | --- |
| lean `4.35.0` proof tree (`proofs/lean/`) | `15` modules, `155` theorem and lemma entries, `143` `#print axioms` checks | `make lean` builds the modules with warnings treated as errors |
| aquarius foundation (`paper/lean/`) | `32` files, `546` theorem and lemma entries, `394` `#print axioms` checks | Aquarius `2.2.2`, theorems A0 through A27 |
| both trees at `c9e639c` | `47` files, `701` theorem and lemma entries, `537` `#print axioms` checks | totals count entries by file. ten files occur byte for byte in both trees. |
| freestanding `wasm/pulsar.wasm` | `183,457` bytes, `0` external imports | `make test` verified bit-exact parity across `-O0`, `-O3` and wasm with `selftest_hash = 0x0a283e72` |
| logical manifold span / dyadic clones | `1,000,000` petabits (`10^21` bits) / `4,398,046,511,104` clones | `0` bytes base array allocated |
| literal resident physical memory | `237,600` b `pbit` slab + `34,520` b `highwayman` arena | constant across `100` to `1,000,000` scale (`arena_ratio = 1.0000x`, `0` b disk writes) |
| single-bit tamper refusals | `480/480` (`128/128` fold `imp-9`, `128/128` `pbit`, `224/224` `hwm`) | fail-closed verification across all carriers and seals |
| severed `120b` kinetic pod proof (`24` members, `depth=42`, `10k` ticks) | `trajectory_hash = 0x3c7dfa8875ed5b33` (`1.346 ms` native, `2.844 ms` wasm) | `110,171` quiet `n3a = 0` checks, `119,829` collisions, `0` momentum/phase/rewind errors |

## paper

[Aquarius: Exact Reading and Writing in a Closed Circulation](https://aquariuslab.org/#paper) · 2.2.4 · [doi 10.5281/zenodo.25673333](https://doi.org/10.5281/zenodo.25673333)

the [paper directory](paper/) contains the [PDF](paper/paper.pdf), [TeX source](paper/paper.tex), [Lean proofs](paper/lean/) and [citation](paper/citation.cff).

## source

[git](https://git.colony.technology/aquariuslab/pulsar) · [GitHub](https://github.com/aquariuslab/pulsar) · [Codeberg](https://codeberg.org/aquariuslab/pulsar)

## license

apache-2.0 (`license`). copyright (c) 2026 colony.technology.
