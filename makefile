cc       ?= cc
wasm_cc  ?= $(shell [ -x /opt/homebrew/opt/llvm/bin/clang ] && echo /opt/homebrew/opt/llvm/bin/clang || echo clang)
lean_bin ?= $(shell command -v lean 2>/dev/null || echo lean)
cflags   := -O3 -std=c11 -Wall -Wextra -Werror -ffp-contract=off
wflags   := --target=wasm32 -O3 -msimd128 -mbulk-memory -fno-builtin -nostdlib -ffp-contract=off -Wall -Wextra -Werror
core_src := src/pbit_core.c src/highwayman_core.c src/qbit_core.c src/pulsar_core.c src/pulsar_acoustic.c src/pulsar_qbit_zkqx.c

.PHONY: all lean native wasm test bench clean

all: native wasm

lean:
	@cd proofs/lean && \
	$(lean_bin) -R . -DwarningAsError=true -o policy.olean policy.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o algebra.olean algebra.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o reverse_uno.olean reverse_uno.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o jolt_spec.olean jolt_spec.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o cavity_core.olean cavity_core.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o kinetic_school.olean kinetic_school.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o recursive_prime_rewind.olean recursive_prime_rewind.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o untraining.olean untraining.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o acoustic_language.olean acoustic_language.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o manifold_4d_swirl.olean manifold_4d_swirl.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o intent_header.olean intent_header.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o highwayman_spec.olean highwayman_spec.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o round_form_spec.olean round_form_spec.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o pulsar_spec.olean pulsar_spec.lean && \
	LEAN_PATH=. $(lean_bin) -R . -DwarningAsError=true -o qbit_zkqx_bridge.olean qbit_zkqx_bridge.lean

native: bin/pulsar

bin/pulsar: include/pulsar.h include/pbit_core.h include/highwayman.h include/qbit.h $(core_src) src/pulsar_cli.c
	@mkdir -p bin
	$(cc) $(cflags) $(core_src) src/pulsar_cli.c -o bin/pulsar.tmp && mv -f bin/pulsar.tmp bin/pulsar

kimi-warm-unfold: bin/kimi_pulsar_warm_unfold

bin/kimi_pulsar_warm_unfold: include/pulsar.h include/pbit_core.h include/highwayman.h include/qbit.h $(core_src) tools/kimi_pulsar_warm_unfold.c
	@mkdir -p bin
	$(cc) $(cflags) $(core_src) tools/kimi_pulsar_warm_unfold.c -ldl -lm -o bin/kimi_pulsar_warm_unfold.tmp && mv -f bin/kimi_pulsar_warm_unfold.tmp bin/kimi_pulsar_warm_unfold

kimi-hosted-campaign: bin/kimi_pulsar_hosted_campaign

bin/kimi_pulsar_hosted_campaign: include/pulsar.h include/pbit_core.h include/highwayman.h include/qbit.h $(core_src) tools/kimi_pulsar_hosted_campaign.c
	@mkdir -p bin
	$(cc) $(cflags) $(core_src) tools/kimi_pulsar_hosted_campaign.c -lpthread -ldl -lm -o bin/kimi_pulsar_hosted_campaign.tmp && mv -f bin/kimi_pulsar_hosted_campaign.tmp bin/kimi_pulsar_hosted_campaign

wasm: wasm/pulsar.wasm

wasm/pulsar.wasm: include/pulsar.h include/pbit_core.h include/highwayman.h include/qbit.h $(core_src)
	@mkdir -p wasm
	$(wasm_cc) $(wflags) -Wl,--no-entry -Wl,--export-dynamic -Wl,--gc-sections $(core_src) -o wasm/pulsar.wasm.tmp && mv -f wasm/pulsar.wasm.tmp wasm/pulsar.wasm

test: native wasm
	@echo "checking -o0 == -o3 == 0-import wasm bit-exact parity"
	@$(cc) -O0 -std=c11 -Wall -Wextra -Werror -ffp-contract=off $(core_src) src/pulsar_cli.c -o bin/pulsar_o0.tmp
	@o0=$$(./bin/pulsar_o0.tmp verify --scale 100); \
	 o3=$$(./bin/pulsar verify --scale 100); \
	 po0=$$(./bin/pulsar_o0.tmp pod-proof | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 po3=$$(./bin/pulsar pod-proof | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 ao0=$$(./bin/pulsar_o0.tmp acoustic-proof --turns 8 | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 ao3=$$(./bin/pulsar acoustic-proof --turns 8 | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 so0=$$(./bin/pulsar_o0.tmp swirl-4d --ticks 64 | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 so3=$$(./bin/pulsar swirl-4d --ticks 64 | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 qo0=$$(./bin/pulsar_o0.tmp qbit-proof | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 qo3=$$(./bin/pulsar qbit-proof | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 zo0=$$(./bin/pulsar_o0.tmp zkqx-exchange | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 zo3=$$(./bin/pulsar zkqx-exchange | node -e 'const d=JSON.parse(require("fs").readFileSync(0,"utf8")); delete d.elapsed_ms; console.log(JSON.stringify(d));'); \
	 rm -f bin/pulsar_o0.tmp; \
	 test "$$o0" = "$$o3" || (echo "verify parity mismatch: o0 != o3"; exit 1); \
	 test "$$po0" = "$$po3" || (echo "pod-proof parity mismatch: o0 != o3"; exit 1); \
	 test "$$ao0" = "$$ao3" || (echo "acoustic-proof parity mismatch: o0 != o3"; exit 1); \
	 test "$$so0" = "$$so3" || (echo "swirl-4d parity mismatch: o0 != o3"; exit 1); \
	 test "$$qo0" = "$$qo3" || (echo "qbit-proof parity mismatch: o0 != o3"; exit 1); \
	 test "$$zo0" = "$$zo3" || (echo "zkqx-exchange parity mismatch: o0 != o3"; exit 1)
	@node -e ' \
	  const fs = require("fs"); \
	  const { execFileSync } = require("child_process"); \
	  const bytes = fs.readFileSync("wasm/pulsar.wasm"); \
	  const mod = new WebAssembly.Module(bytes); \
	  const imps = WebAssembly.Module.imports(mod); \
	  if (imps.length !== 0) { console.error("expected 0 wasm imports, got", imps.length); process.exit(1); } \
	  const natV = JSON.parse(execFileSync("./bin/pulsar", ["verify", "--scale", "100"], { encoding: "utf8" })); \
	  const wasmV = JSON.parse(execFileSync("node", ["bin/pulsar.mjs", "verify", "--wasm", "--scale", "100", "--json"], { encoding: "utf8" })); \
	  if (natV.selftest_hash !== wasmV.selftest_hash || natV.pod_proof_hash !== wasmV.pod_proof_hash || wasmV.status !== "pass") { \
	    console.error("wasm verify parity mismatch", natV, wasmV); process.exit(1); \
	  } \
	  const natP = JSON.parse(execFileSync("./bin/pulsar", ["pod-proof"], { encoding: "utf8" })); \
	  const wasmP = JSON.parse(execFileSync("node", ["bin/pulsar.mjs", "pod-proof", "--wasm", "--json"], { encoding: "utf8" })); \
	  if (natP.trajectory_hash !== wasmP.trajectory_hash || natP.trajectory_hash !== "0x3c7dfa8875ed5b33") { \
	    console.error("wasm pod-proof parity mismatch", natP, wasmP); process.exit(1); \
	  } \
	  const natA = JSON.parse(execFileSync("./bin/pulsar", ["acoustic-proof", "--turns", "8"], { encoding: "utf8" })); \
	  const wasmA = JSON.parse(execFileSync("node", ["bin/pulsar.mjs", "acoustic-proof", "--turns", "8", "--wasm", "--json"], { encoding: "utf8" })); \
	  if (natA.dialogue_hash !== wasmA.dialogue_hash || natA.reply_pcm_hash !== wasmA.reply_pcm_hash || wasmA.status !== "pass" || wasmA.text_tokens_used !== 0) { \
	    console.error("wasm acoustic-proof parity mismatch", natA, wasmA); process.exit(1); \
	  } \
	  const natS = JSON.parse(execFileSync("./bin/pulsar", ["swirl-4d", "--ticks", "64"], { encoding: "utf8" })); \
	  const wasmS = JSON.parse(execFileSync("node", ["bin/pulsar.mjs", "swirl-4d", "--ticks", "64", "--wasm", "--json"], { encoding: "utf8" })); \
	  if (natS.swirl_hash !== wasmS.swirl_hash || natS.plate_digest !== wasmS.plate_digest || wasmS.status !== "pass" || wasmS.pbit_slab_end !== 237600) { \
	    console.error("wasm swirl-4d parity mismatch", natS, wasmS); process.exit(1); \
	  } \
	  const enc = JSON.parse(execFileSync("./bin/pulsar", ["form-encode", "sovereign kinetic pod"], { encoding: "utf8" })); \
	  const decW = JSON.parse(execFileSync("node", ["bin/pulsar.mjs", "form-decode", enc.plate_hex, "--wasm", "--json"], { encoding: "utf8" })); \
	  const decN = JSON.parse(execFileSync("./bin/pulsar", ["form-decode", enc.plate_hex], { encoding: "utf8" })); \
	  if (decW.text !== "sovereign kinetic pod" || decN.text !== "sovereign kinetic pod") { \
	    console.error("form encode/decode mismatch", decW, decN); process.exit(1); \
	  } \
	  const natQ = JSON.parse(execFileSync("./bin/pulsar", ["qbit-proof"], { encoding: "utf8" })); \
	  const wasmQ = JSON.parse(execFileSync("node", ["bin/pulsar.mjs", "qbit-proof", "--wasm", "--json"], { encoding: "utf8" })); \
	  if (natQ.cavity_hash_forward !== wasmQ.cavity_hash_forward || natQ.cavity_hash_rewind !== wasmQ.cavity_hash_rewind || wasmQ.status !== "pass" || wasmQ.cavity_bytes !== 4096 || wasmQ.rewind_errors !== 0) { \
	    console.error("wasm qbit-proof parity mismatch", natQ, wasmQ); process.exit(1); \
	  } \
	  const natZ = JSON.parse(execFileSync("./bin/pulsar", ["zkqx-exchange"], { encoding: "utf8" })); \
	  const wasmZ = JSON.parse(execFileSync("node", ["bin/pulsar.mjs", "zkqx-exchange", "--wasm", "--json"], { encoding: "utf8" })); \
	  if (natZ.wire_digest !== wasmZ.wire_digest || natZ.statement_digest !== wasmZ.statement_digest || natZ.exit_message !== wasmZ.exit_message || wasmZ.status !== "pass" || wasmZ.one_bit_per_bit_ok !== 1 || wasmZ.negative_control_ok !== 1) { \
	    console.error("wasm zkqx-exchange parity mismatch", natZ, wasmZ); process.exit(1); \
	  } \
	  console.log(JSON.stringify({ status: "pass", selftest_hash: wasmV.selftest_hash, pod_proof_hash: wasmP.trajectory_hash, acoustic_hash: wasmA.dialogue_hash, swirl_4d_hash: wasmS.swirl_hash, qbit_fwd_hash: wasmQ.cavity_hash_forward, zkqx_stmt_hash: wasmZ.statement_digest, wasm_bytes: bytes.length, wasm_imports: imps.length, pbit_slab_bytes: wasmV.pbit_resident_slab_bytes, hwm_arena_bytes: wasmV.hwm_arena_bytes, qbit_cavity_bytes: wasmQ.cavity_bytes })); \
	'
	@echo "all pulsar parity gates pass"

bench: native wasm
	@./bin/pulsar bench --ticks 10000
	@node bin/pulsar.mjs bench --wasm --ticks 10000 --json

clean:
	rm -f bin/pulsar bin/*.tmp proofs/lean/*.olean

.PHONY: laws
laws: laws/d4_lifting.c laws/d4_lifting.inc
	@set -eu; d=$$(mktemp -d); trap 'rm -rf "$$d"' EXIT; \
	 cc -std=c11 -Wall -Wextra -Werror -ffp-contract=off -O3 -Ilaws laws/d4_lifting.c -o "$$d/o3" -lm; \
	 cc -std=c11 -Wall -Wextra -Werror -ffp-contract=off -O0 -Ilaws laws/d4_lifting.c -o "$$d/o0" -lm; \
	 cc -std=c11 -Wall -Wextra -Werror -ffp-contract=off -O2 -DGLEAN_TRUE -Ilaws laws/d4_lifting.c -o "$$d/true" -lm; \
	 O3=$$("$$d/o3"); O0=$$("$$d/o0"); TR=$$("$$d/true" 2>"$$d/w.txt"); \
	 test "$$O3" = "$$O0" && test "$$O3" = "$$TR"; \
	 grep -Eq '^[0-9]+ numbers were asked for and 0 of them were wrong$$' "$$d/w.txt"; \
	 echo "$$O3"
