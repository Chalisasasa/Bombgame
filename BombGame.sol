// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract BombGame {

    address public owner;

    constructor() {
        owner = msg.sender;
    }

    // รับเงินเพื่อเล่นเกม
    function play() public payable {
        require(msg.value == 0.00001 ether, "Must pay 0.00001 BNB to play");
    }

    // จ่ายรางวัลให้ผู้เล่น
    function rewardPlayer(address player, uint amount) public {
        require(msg.sender == owner, "Only owner");
        payable(player).transfer(amount);
    }

    // เติมเงินเข้า contract
    receive() external payable {}

    // เช็ค balance contract
    function getBalance() public view returns(uint){
        return address(this).balance;
    }

    // owner ถอนเงิน
    function withdraw(uint amount) public {
        require(msg.sender == owner, "Only owner");
        payable(owner).transfer(amount);
    }

}