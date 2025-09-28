// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/imp.sol";

contract Testimp is Test{
    adminchange c;
    function setUp() public{
        c=new adminchange();

    }
    function test_succ() public{
    address newuser=address(0x123);
        c.changeadmin(newuser);
    }
    function test_fail() public{
        vm.prank(address(1));
        vm.expectRevert();
        c.changeadmin(address(2));
    }

}