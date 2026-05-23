// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

interface IZKVerifier {
    function verifyProof(uint[2] calldata a, uint[2][2] calldata b, uint[2] calldata c, uint[1] calldata input) external view returns (bool);
}

contract ZKVoting is Ownable {
    IZKVerifier public immutable verifier;
    mapping(uint256 => bool) public nullifiers;
    uint256 public voteCountYes;
    uint256 public voteCountNo;

    event VoteCast(bool choice);

    constructor(address _verifier) Ownable(msg.sender) {
        verifier = IZKVerifier(_verifier);
    }

    /**
     * @dev Cast an anonymous vote using a ZK proof.
     * @param a, b, c - Standard zk-SNARK proof components.
     * @param input - [nullifierHash, choice]
     */
    function castVote(
        uint[2] calldata a,
        uint[2][2] calldata b,
        uint[2] calldata c,
        uint[2] calldata input // input[0] is nullifier, input[1] is choice (1 or 0)
    ) external {
        uint256 nullifier = input[0];
        uint256 choice = input[1];

        require(!nullifiers[nullifier], "Identity has already voted");
        require(verifier.verifyProof(a, b, c, [nullifier]), "Invalid ZK proof");

        nullifiers[nullifier] = true;
        
        if (choice == 1) {
            voteCountYes++;
        } else {
            voteCountNo++;
        }

        emit VoteCast(choice == 1);
    }
}
