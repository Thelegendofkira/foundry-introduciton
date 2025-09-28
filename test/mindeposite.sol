// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/mindeposite.sol";
import {console} from  "forge-std/console.sol";

contract Testmindep is Test{
    mindep c;
    function setUp() public {
        c=new mindep();
    }
    function test_succ() public {
        console.logAddress(msg.sender);
        console.logAddress(address(this));
        vm.deal(address(this),10 ether);

        c.deposit{value:2 ether}();
        assertEq(address(c).balance, 2 ether,"ether not recieved");

    }
    function test_failure() public{
    
        vm.deal(address(this),10 ether);
vm.expectRevert();
    c.deposit{value:0.5 ether}();
        

      
    }
}