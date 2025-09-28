// SPDX-License-Identifier: Unlicense
import {console} from "forge-std/console.sol";
pragma solidity ^0.8.13;


contract mindep{
    uint public mindeposite=1 ether;
    mapping(address=>uint) public  book;
    function deposit() public payable{
        console.logAddress(msg.sender);
        uint dep=msg.value;
        require(dep>mindeposite,"minimum blaace exprected");
        book[msg.sender]+=dep;
    }
}