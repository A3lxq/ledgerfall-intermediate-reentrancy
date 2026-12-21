// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/// @title ReentrantVault
/// @notice Ledgerfall Labs' savings vault. `withdraw` sends ETH out before
/// zeroing the caller's recorded balance -- the classic checks-effects-
/// interactions violation. A malicious contract's `receive()` can call back
/// into `withdraw` before the first call ever reaches the line that would
/// have zeroed it out, and keep doing so for as long as the vault still has
/// real ETH to send.
contract ReentrantVault {
    mapping(address => uint256) public balances;

    event Deposit(address indexed who, uint256 amount);
    event Withdraw(address indexed who, uint256 amount);

    constructor() payable {}

    function deposit() external payable {
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    function withdraw() external {
        uint256 bal = balances[msg.sender];
        require(bal > 0, "nothing to withdraw");
        (bool ok, ) = msg.sender.call{value: bal}("");
        require(ok, "transfer failed");
        balances[msg.sender] = 0;
        emit Withdraw(msg.sender, bal);
    }

    function isSolved() public view returns (bool) {
        return address(this).balance == 0;
    }
}
