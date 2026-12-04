/*
 * core.c - sample "protected" core logic for the Tigress + Emscripten
 * WASM proof-of-concept.
 *
 * Simulates the kind of function a shipped product might want to protect
 * client-side: a license-key / score validator combining arithmetic,
 * branching and a loop. Not real licensing logic - just a representative
 * stand-in with the right shape (four-op arithmetic, conditionals, loop)
 * for testing whether Tigress virtualization survives an Emscripten/WASM
 * build and visibly obscures the logic in the compiled output.
 */

#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

/* Deterministic score/validation core: combines a "license-ish" key check
 * with a tier-based score computation. Pure integer arithmetic, a few
 * branches, and a loop - easy to eyeball in source, and easy to compare
 * against disassembly/wat output before and after obfuscation. */
int compute_license_score(int key, int tier, int rounds) {
    int acc = key;
    int i;

    /* Branch 1: basic key sanity / "tier" gating */
    if (tier < 0) {
        tier = 0;
    } else if (tier > 9) {
        tier = 9;
    }

    /* Loop: iterative mixing, the kind of thing a VM dispatcher has to
     * reproduce faithfully across many bytecode steps. */
    for (i = 0; i < rounds; i++) {
        if ((acc % 7) == 0) {
            acc = acc + (tier * 13) - 5;
        } else if ((acc % 3) == 0) {
            acc = acc * 2 - tier;
        } else {
            acc = acc - (i + 1) + tier;
        }

        /* Keep the accumulator bounded and force a division + modulo,
         * both arithmetic ops Tigress's EncodeArithmetic can transform
         * into mixed boolean-arithmetic expressions. */
        if (acc < 0) {
            acc = -acc;
        }
        acc = (acc * 31 + 17) % 100003;
    }

    /* Branch 2: final tier-weighted adjustment */
    if (acc > 50000) {
        acc = acc / (tier + 1);
    } else {
        acc = acc + tier * tier;
    }

    return acc;
}

int main(int argc, char **argv) {
    int key = 123456;
    int tier = 4;
    int rounds = 20;

    if (argc > 1) key = atoi(argv[1]);
    if (argc > 2) tier = atoi(argv[2]);
    if (argc > 3) rounds = atoi(argv[3]);

    int score = compute_license_score(key, tier, rounds);

    printf("key=%d tier=%d rounds=%d score=%d\n", key, tier, rounds, score);
    return 0;
}
