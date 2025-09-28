// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract adminchange{
    address owner;
    constructor(){
        owner=msg.sender;
    }
    function changeadmin(address proxy) public{
        require(owner==msg.sender);
        owner=proxy;
    }
}