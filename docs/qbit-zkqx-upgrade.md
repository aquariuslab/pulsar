# qbit longitudinal a-mode and zkqx upgrade design for pulsar

## 1. architectural fit and section 4 ledger separation

`pulsar` currently executes nested kinetic pods inside a `237,600`-byte constant resident `pbit` manifold slab paired with a `34,520`-byte `highwayman` `grp1` transport arena, plus a `262,144`-byte contact mask buffer for sequential tick-by-tick collision rewind (`o(t)`).

integrating `qbit` (soft/pass-h pair mode) and `zkqx` (1-bit-per-bit differential `qbit` parity wire + designated-verifier ristretto255 schnorr receipt boundary) upgrades two concrete hot paths inside `pulsar` without enlarging the `pbit` slab or adding any external wasm imports:

| subsystem | literal resident bytes | logical / operational span | rewind / verification guarantee |
| --- | --- | --- | --- |
| `pbit` sparse manifold | `237,600` b | `10^15` logical pbits / `2^42` pod clones | exact two-sided cavity rewind (`0` exterior history) |
| `highwayman` `grp1` arena | `34,520` b | authenticated geometric round-point lateral line | fail-closed non-form rejection + rs-4 healing |
| `qbit` longitudinal a-mode cavity | `4,096` b (`256` pass-h particles) | `10^30` sites/side (`10^15 x 10^15`), `3` signed `28`-bit clocks | `o(1)` mod-4 periodic jumps, rank `1 <-> 2` entanglement, `0` exterior history |
| `zkqx` wire + receipt boundary | `4,096` b register (reused) | `1`-bit-per-bit wire (`wire_len == plate_len`) | lossless bijection, isolated-receiver invariance, `64` b compact / `96` b bound receipts |

## 2. mapping qbit longitudinal a-mode to pulsar theorem a16

theorem a16 (*one clock, every channel*, `paper/paper.tex`) couples longitudinal modes across two guides sharing one compliant wall under a single clock. `qbit`'s soft/pass-h pair mode (`q_soft_init`, `q_drive`, `q_clock`, `q_link`, `q_mesh`, `q_joint`) realizes this discrete spine directly in `4,096` bytes (`64x` smaller than `g_contact_mask`):

- **three independent signed 28-bit clocks:** `which = 0` drives the longitudinal `a`-mode (`s` gate), `which = 1` drives the conjugate `b`-mode (`sdg` gate), and `which = 2` drives both together with cross-manifold `q_link` coupling.
- **`o(1)` periodic horizon jumping:** because both local modes and the coupled outer tick have exact period `4` (`pulsar_qbit_o1_clock_law`), advancing or rewinding `±10^7`–`±10^8` ticks executes in at most `3` integer cavity steps while maintaining exact modular `28`-bit clock accounting.
- **collective `10^60`-edge mesh collapse:** `q_mesh` collapses all prefix-pair cross-couplings in `o(log n)` parity rank lookups (`pulsar_qbit_rank_and_mesh`), preserving rank on even prefixes and toggling schmidt rank `1 <-> 2` involutively on odd prefixes.

## 3. mapping zkqx differential wire + receipt protocol to pulsar grp1

`pulsar`'s `grp1` lateral line authenticates geometric plates with siphash and reed-solomon parity, while `zkqx` contributes two complementary guarantees:

1. **zero-expansion differential phase wire (`pulsar_zkqx_phase_encode` / `pulsar_zkqx_phase_decode`):** carries every `grp1` plate bit as one `qbit` parity sample (`wire_bytes == grp1_plate_bytes`), proved bijective and isolated-observer-invariant in `proofs/lean/qbit_zkqx_bridge.lean`.
2. **fail-closed authentication + host-boundary receipts:** `zkqx`'s public schedule adds no secrecy on its own; layering it over `grp1` guarantees that any single-bit wire alteration causes `hwm_form_decode_exit` to reject fail-closed (`negative_control_ok == 1`), while `statement_digest` binds the recovered `grp1` exchange cleanly into `zkqx`'s host-boundary ristretto255 designated-verifier schnorr receipts (`64` b compact / `n + 144` b total; `96` b bound / `n + 208` b total).

## 4. verification commands

```sh
make clean && make all && make test && make lean
./bin/pulsar qbit-proof --sa 10000003 --sb -7000001 --so 10000001
./bin/pulsar zkqx-exchange --msg "sovereign longitudinal cavity"
node bin/pulsar.mjs qbit-proof --wasm --json
node bin/pulsar.mjs zkqx-exchange --wasm --json
```
