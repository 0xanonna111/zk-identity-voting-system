pragma circom 2.0.0;

include "node_modules/circomlib/circuits/poseidon.circom";

template AnonymousVote() {
    // Private inputs
    signal input secret;
    signal input identityNullifier;

    // Public inputs
    signal output nullifierHash;

    // Components
    component poseidon = Poseidon(2);
    poseidon.inputs[0] <== secret;
    poseidon.inputs[1] <== identityNullifier;

    nullifierHash <== poseidon.out;
}

component main = AnonymousVote();
