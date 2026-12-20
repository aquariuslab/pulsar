#ifndef PBIT_CORE_H
#define PBIT_CORE_H

/*
 * pbit_core.h — public freestanding iso c11 declarations for vendored src/pbit_core.c
 */

#include <stddef.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct {
    uint32_t lane[4];
} PbitParticle16;

typedef struct {
    uint64_t bank_id;
    uint64_t coord;
    uint64_t hilbert48;
    uint64_t zeckendorf_lo;
    uint64_t zeckendorf_hi;
    uint64_t payload64;
    uint32_t qx, qy, qz;
    uint32_t n3a_trit;
    uint32_t parity_ok;
    uint32_t vacuum_inv_ok;
    double   trig_cos;
    double   trig_sin;
    PbitParticle16 carrier;
} PbitProbeResult;

typedef struct {
    uint32_t passed;
    uint32_t hilbert_errors;
    uint32_t zeckendorf_errors;
    uint32_t parity_errors;
    uint32_t vacuum_inv_errors;
    uint32_t rewind_errors;
    uint32_t tamper_detected;
    uint32_t tamper_tested;
    uint32_t selftest_hash;
    uint32_t resident_slab_bytes;
    uint64_t logical_pbits;
} PbitSelftestReport;

uint64_t            pbit_hilbert48_encode(uint32_t qx, uint32_t qy, uint32_t qz);
void                pbit_hilbert48_decode(uint64_t key48, uint32_t *qx, uint32_t *qy, uint32_t *qz);
void                pbit_init(uint64_t num_pbits, uint64_t seed_key);
uint32_t            pbit_resident_slab_bytes(void);
uint32_t            pbit_vault_count(void);
uint32_t            pbit_undo_depth(void);
uint64_t            pbit_seal_word(uint32_t idx);
int32_t             pbit_write(uint64_t bank_id, uint64_t coord, uint64_t payload64, uint32_t n3a_trit);
int32_t             pbit_rewind(uint32_t steps);
PbitProbeResult    *pbit_probe(uint64_t bank_id, uint64_t coord);
uint64_t            pbit_bench_probes(uint64_t num_pbits, uint32_t n_ops);
uint8_t            *pbit_merkle_root_buf(void);
int32_t             pbit_bank_merkle_root(uint64_t bank_id, uint8_t *out_root);
PbitSelftestReport *pbit_selftest(uint64_t num_pbits);

#ifdef __cplusplus
}
#endif

#endif /* PBIT_CORE_H */
