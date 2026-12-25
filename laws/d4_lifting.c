#include <inttypes.h>
#include <stdio.h>
#include <string.h>

#include "d4_lifting.inc"
#include "../src/pbit_softmath_kv.h"

static uint64_t fnv64(uint64_t h, uint64_t v) {
    for (int i = 0; i < 8; i++) {
        h ^= (v >> (i * 8)) & 0xFFu;
        h *= 1099511628211ULL;
    }
    return h;
}

int main(void) {
    uint64_t digest = 1469598103934665603ULL;
    uint64_t rng = 0x50554c5341523031ULL;

    for (int trial = 0; trial < 256; trial++) {
        const int n_half = 8 + (trial % 57);
        int32_t ref_s[64], ref_d[64];
        pulsar_lift w;
        memset(&w, 0, sizeof(w));

        for (int i = 0; i < n_half; i++) {
            rng = pbit_sm_ts03_sm64(rng + (uint64_t)i);
            ref_s[i] = (int32_t)((rng & 0xFFFFu) - 32768u);
            ref_d[i] = (int32_t)(((rng >> 16) & 0xFFFFu) - 32768u);
            w.s_even[i] = ref_s[i];
            w.d_odd[i] = ref_d[i];
        }
        const pulsar_lift orig = w;

        pbit_sm_cdf53_lift_fwd(ref_s, ref_d, n_half);
        cdf53_lift(&w, (int64_t)n_half);
        for (int i = 0; i < n_half; i++) {
            if (w.s_even[i] != ref_s[i] || w.d_odd[i] != ref_d[i]) {
                fprintf(stderr, "cdf53 forward mismatch trial=%d i=%d\n", trial, i);
                return 1;
            }
            digest = fnv64(digest, ((uint64_t)(uint32_t)w.s_even[i] << 32) | (uint32_t)w.d_odd[i]);
        }

        pbit_sm_cdf53_lift_inv(ref_s, ref_d, n_half);
        cdf53_lift_back(&w, (int64_t)n_half);
        if (memcmp(&w, &orig, sizeof(w)) != 0) {
            fprintf(stderr, "cdf53 reverse mismatch trial=%d\n", trial);
            return 2;
        }
        for (int i = 0; i < n_half; i++) {
            if (w.s_even[i] != ref_s[i] || w.d_odd[i] != ref_d[i]) return 3;
        }
    }

    /* D4 integer basis parity matching pulsar_core.c D4v4 transform */
    for (int trial = 0; trial < 1024; trial++) {
        rng = pbit_sm_ts03_sm64(rng ^ (uint64_t)trial);
        int32_t d[4];
        d[0] = (int32_t)((rng & 15u) - 8);
        d[1] = (int32_t)(((rng >> 4) & 15u) - 8);
        d[2] = (int32_t)(((rng >> 8) & 15u) - 8);
        d[3] = (int32_t)(((rng >> 12) & 15u) - 8);
        if ((d[0] + d[1] + d[2] + d[3]) & 1) d[0] += 1; /* D4 even-sum lattice invariant */

        pulsar_lift w;
        memset(&w, 0, sizeof(w));
        for (int k = 0; k < 4; k++) w.d4[k] = d[k];
        const pulsar_lift orig = w;

        d4_basis(&w);
        int32_t rz3 = d[3], rz2 = rz3 + d[2], rz1 = rz2 + d[1], rz0 = (d[0] + rz1) >> 1;
        if (w.z[0] != rz0 || w.z[1] != rz1 || w.z[2] != rz2 || w.z[3] != rz3 ||
            w.d4[0] != 0 || w.d4[1] != 0 || w.d4[2] != 0 || w.d4[3] != 0) {
            fprintf(stderr, "d4 forward mismatch trial=%d\n", trial);
            return 4;
        }
        digest = fnv64(digest, ((uint64_t)(uint32_t)w.z[0] << 32) | (uint32_t)w.z[1]);
        d4_basis_back(&w);
        if (memcmp(&w, &orig, sizeof(w)) != 0) {
            fprintf(stderr, "d4 reverse mismatch trial=%d\n", trial);
            return 5;
        }
    }

    printf("%zu bytes, 256 cdf53 and 1024 d4 vectors, %016" PRIx64 ", returned\n",
           sizeof(pulsar_lift), digest);
    return 0;
}
