// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {console} from  "forge-std/console.sol";

contract MyToken is ERC20 {
    uint public number;
    address public owner;
    constructor(address _owner) ERC20("JaideepToken", "JD") {
        owner=_owner;
    }
    function mint(address to, uint amount) public {
        console.logString("minted tokens");
        require(msg.sender==owner);
        _mint(to, amount);
    }
}