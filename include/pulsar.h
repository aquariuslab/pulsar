#ifndef PULSAR_H
#define PULSAR_H

/*
 * pulsar.h — freestanding iso c11 sovereign nested kinetic pod engine
 *
 * unifies hosted mode (warm-once trigonometric + n3a + n2 delta cell folding for
 * open-weight checkpoints) and native mode (lossless innerface settling and nested
 * kinetic schools) on one verified cavity law over:
 *   - pbit (`237,600` b constant resident sparse manifold slab)
 *   - highwayman (`grp1` form-locked geometric round-point lateral line)
 *   - imp-9 `224` b incremental seals (`4 x 16` b pass-h carriers + `160` b oracle)
 *
 * strict iso c11 (-Wall -Wextra -Werror -ffp-contract=off), zero hot malloc,
 * zero external libraries, zero wasm imports.
 */

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

#include "highwayman.h"

#ifdef __cplusplus
#define PULSAR_STATIC_ASSERT(cond, msg) static_assert((cond), msg)
extern "C" {
#else
#define PULSAR_STATIC_ASSERT(cond, msg) _Static_assert((cond), msg)
#endif

#ifdef __wasm__
#define PULSAR_EXPORT __attribute__((visibility("default")))
#else
#define PULSAR_EXPORT
#endif

/* ============================================================================
 * 1. canonical constants
 * ============================================================================ */

#define PULSAR_MODE_HOSTED          0u
#define PULSAR_MODE_NATIVE          1u

#define PULSAR_MAX_MEMBERS          32u
#define PULSAR_MAX_TICKS            65536u
#define PULSAR_SL2_MOD              65521u
#define PULSAR_COLLISION_GAP        32LL

#define PULSAR_PHASE_M              1474560000ULL
#define PULSAR_LAYER_MAGIC          0x52534c50u /* "PLSR" le */
#define PULSAR_BLOCK_SIZE           32u
#define PULSAR_VACUUM_U32           0x3f800000u

#define PULSAR_N3A_VACUUM           0u
#define PULSAR_N3A_TRIG_GEN         1u
#define PULSAR_N3A_TRIG_DELTA       2u
#define PULSAR_N3A_DIRECT           3u

#define PULSAR_PBIT_SLAB_EXPECTED   237600u
#define PULSAR_HWM_ARENA_EXPECTED   34520u

/* ============================================================================
 * 2. fixed-layout structures (verified by _Static_assert)
 * ============================================================================ */

typedef struct {
    int64_t  pos;
    int64_t  vel;
    int64_t  phase;
    uint32_t w[4];
    uint32_t trit;       /* 0 = n3a quiet sleep, 2 = active boundary contact */
    uint32_t mode;       /* PULSAR_MODE_HOSTED or PULSAR_MODE_NATIVE */
    uint64_t pbit_bank;
    uint64_t pbit_coord;
} pulsar_member_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_member_t) == 64, "pulsar_member_t must be 64 b");

typedef struct {
    uint32_t mode;
    uint32_t member_count;
    uint32_t dyadic_depth;
    uint32_t ticks_elapsed;
    uint32_t quiet_sleep_checks;
    uint32_t collision_events;
    uint32_t law_zero_surprise_steps;
    uint32_t sparse_n2_surprises;
    uint32_t momentum_errors;
    uint32_t phase_errors;
    uint32_t rewind_errors;
    uint32_t pbit_slab_bytes;
    uint64_t logical_clones;
    uint64_t trajectory_hash;
    int64_t  total_momentum;
    int64_t  total_phase;
    uint64_t imp9_seal_lo;
    uint64_t imp9_seal_hi;
} pulsar_pod_status_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_pod_status_t) == 96, "pulsar_pod_status_t must be 96 b");

typedef struct {
    int32_t  amp_q16;
    uint32_t phase0;
    uint32_t dphase;
    int32_t  cayley_q16;
} pulsar_trig_params_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_trig_params_t) == 16, "pulsar_trig_params_t must be 16 b");

typedef struct {
    uint32_t magic;
    uint32_t layer_idx;
    uint32_t rows;
    uint32_t cols;
    uint32_t num_blocks;
    uint32_t payload_bytes;
    uint32_t quant_scale_bits;
    uint32_t n3a_vacuum_blocks;
    uint32_t n3a_trig_blocks;
    uint32_t n3a_delta_blocks;
    uint32_t n3a_direct_blocks;
    uint32_t flags;
} pulsar_layer_hdr_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_layer_hdr_t) == 48, "pulsar_layer_hdr_t must be 48 b");

/* canonical 224-byte imp-9 seal = 4 x 16 b pass-h normal-shell carriers + 160 b hwm_oracle160 */
typedef struct {
    hwm_particle16_t carriers[4];
    hwm_oracle160_t  oracle;
} pulsar_imp9_seal_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_imp9_seal_t) == 224, "pulsar_imp9_seal_t must be 224 b");

typedef struct {
    uint32_t ok;
    uint32_t plate_bytes;
    uint32_t point_count;
    uint32_t ring_count;
    uint32_t finders_ok;
    uint32_t rs_healed;
    uint32_t raw_lang_refused;
    uint32_t plaintext_leaks;
    uint32_t exit_decode_ok;
    uint32_t exit_msg_len;
    uint64_t field_digest;
} pulsar_grp1_report_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_grp1_report_t) == 48, "pulsar_grp1_report_t must be 48 b");

typedef struct {
    uint32_t member_count;
    uint32_t dyadic_depth;
    uint32_t ticks_run;
    uint32_t quiet_sleep_checks;
    uint32_t collision_events;
    uint32_t law_zero_surprise_steps;
    uint32_t sparse_n2_surprises;
    uint32_t pbit_slab_start;
    uint32_t pbit_slab_end;
    uint32_t hwm_arena_bytes;
    uint32_t grp1_point_count;
    uint32_t grp1_finders_ok;
    uint32_t grp1_rs_healed;
    uint32_t grp1_raw_lang_refused;
    uint32_t grp1_plaintext_leaks;
    uint32_t momentum_errors;
    uint32_t phase_errors;
    uint32_t rewind_errors;
    uint32_t exit_decode_ok;
    uint32_t exit_msg_len;
    uint64_t logical_clones;
    uint64_t trajectory_hash;
} pulsar_pod_proof_report_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_pod_proof_report_t) == 96, "pulsar_pod_proof_report_t must be 96 b");

typedef struct {
    uint32_t passed;
    uint32_t hosted_mode_ok;
    uint32_t native_mode_ok;
    uint32_t pbit_slab_bytes;
    uint32_t hwm_arena_bytes;
    uint32_t pbit_selftest_ok;
    uint32_t hwm_selftest_ok;
    uint32_t fold_layer_ok;
    uint32_t fold_tamper_rejected;
    uint32_t fold_tamper_tested;
    uint32_t grp1_exchange_ok;
    uint32_t grp1_raw_lang_refused;
    uint32_t grp1_rs_healed;
    uint32_t pod_proof_ok;
    uint32_t momentum_errors;
    uint32_t phase_errors;
    uint32_t rewind_errors;
    uint32_t pbit_tamper_rejected;
    uint32_t pbit_tamper_tested;
    uint32_t hwm_tamper_rejected;
    uint32_t hwm_tamper_tested;
    uint32_t selftest_hash;
    uint64_t pod_proof_hash;
    uint64_t logical_pbits;
    uint64_t logical_clones;
} pulsar_selftest_report_t;
PULSAR_STATIC_ASSERT(sizeof(pulsar_selftest_report_t) == 112, "pulsar_selftest_report_t must be 112 b");

/* ============================================================================
 * 3. public freestanding api (native c11 + 0-import wasm32-simd128)
 * ============================================================================ */

/* core pod lifecycle */
PULSAR_EXPORT int32_t  pulsar_birth(
    uint32_t mode,
    uint32_t w0, uint32_t w1, uint32_t w2, uint32_t w3,
    uint32_t shear_a, uint32_t shear_b,
    uint32_t member_count, uint32_t dyadic_depth
);

PULSAR_EXPORT uint64_t pulsar_step_pod(uint32_t ticks);
PULSAR_EXPORT uint32_t pulsar_rewind_pod(uint32_t ticks);
PULSAR_EXPORT uint32_t pulsar_resident_slab_bytes(void);
PULSAR_EXPORT uint32_t pulsar_hwm_arena_bytes(void);
PULSAR_EXPORT pulsar_pod_status_t *pulsar_pod_status(void);

/* hosted mode: warm-once trigonometric + n3a + n2 golomb-rice delta cell folding */
PULSAR_EXPORT int32_t pulsar_fold_hosted_layer(
    uint32_t            layer_idx,
    uint32_t            rows,
    uint32_t            cols,
    const float        *weights_f32,
    uint64_t            seed_key,
    uint8_t            *out_buf,
    size_t              out_cap,
    size_t             *out_written,
    pulsar_imp9_seal_t *seal_out
);

PULSAR_EXPORT int32_t pulsar_unfold_hosted_layer(
    const uint8_t      *folded_buf,
    size_t              folded_len,
    uint64_t            seed_key,
    float              *out_weights,
    uint32_t            out_elem_cap,
    pulsar_layer_hdr_t *hdr_out
);

PULSAR_EXPORT int32_t pulsar_verify_hosted_layer(
    const uint8_t *folded_buf,
    size_t         folded_len,
    uint64_t       seed_key
);

/* lateral-line highwayman grp1 form-locked geometric round-point exchange */
PULSAR_EXPORT int32_t pulsar_grp1_exchange(
    const uint8_t        *msg_in,
    size_t                msg_len,
    uint8_t              *plate_out,
    size_t                plate_cap,
    size_t               *plate_len_out,
    uint8_t              *exit_msg_out,
    size_t                exit_msg_cap,
    pulsar_grp1_report_t *report_out
);

/* canonical severed 120b kinetic pod proof (reproduces 0x3c7dfa8875ed5b33 bit-exact) */
PULSAR_EXPORT uint64_t pulsar_run_pod_proof(
    uint32_t w0, uint32_t w1, uint32_t w2, uint32_t w3,
    uint32_t shear_a, uint32_t shear_b,
    uint32_t member_count, uint32_t dyadic_depth,
    uint32_t ticks, uint32_t msg_len
);

/* verification, benchmark, and scale-invariance metrology */
PULSAR_EXPORT pulsar_selftest_report_t *pulsar_selftest(uint32_t scale_iters);
PULSAR_EXPORT uint64_t                  pulsar_bench_ticks(uint32_t total_ticks);
PULSAR_EXPORT uint64_t                  pulsar_slope_window(uint64_t logical_scale, uint32_t window_ops);

/* wasm freestanding buffer accessors (zero heap, zero imports) */
PULSAR_EXPORT uint8_t                   *pulsar_wasm_scratch_ptr(void);
PULSAR_EXPORT uint8_t                   *pulsar_in_msg_ptr(void);
PULSAR_EXPORT uint8_t                   *pulsar_exit_msg_ptr(void);
PULSAR_EXPORT pulsar_pod_proof_report_t *pulsar_pod_proof_report_ptr(void);
PULSAR_EXPORT pulsar_selftest_report_t  *pulsar_selftest_report_ptr(void);

#ifdef __cplusplus
}
#endif

#endif /* PULSAR_H */
