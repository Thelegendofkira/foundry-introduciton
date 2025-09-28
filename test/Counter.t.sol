// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/erc20.sol";


contract TestKiratCoin is Test {
     event Transfer(address indexed from, address indexed to, uint256 value);

    MyToken c;

    function setUp() public {
        c = new MyToken(address(this));
    }

    function testMint() public {
        // c.mint(address(this), 100);
        // assertEq(c.balanceOf(address(this)), 100 ,"ok");
        // assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), uint256(0) ,"ok");

        // c.mint(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 100);
        // assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 100, "ok");
        //0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f
        c.mint(address(this),100);
        assertEq(c.balanceOf(address(this)), 100,"ok");
        c.mint(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,100);
        assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 100,"ok");

    }

    function testTransfer() public {
        c.mint(address(this), 100);
        c.transfer(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 50);
        
        assertEq(c.balanceOf(address(this)), 50);
        assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 50);

        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);
        c.transfer(address(this), 50);

        assertEq(c.balanceOf(address(this)), 100);
        assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 0);
    }

    function testApprovals() public {
        c.mint(address(this), 100);

        c.approve(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 10);

        assertEq(c.allowance(address(this), 0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 10);
        assertEq(c.allowance(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, address(this)), 0);
        
        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);
        c.transferFrom(address(this), 0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 5);

        assertEq(c.balanceOf(address(this)), 95, "ok");
        assertEq(c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 5, "ok");
        assertEq(c.allowance(address(this), 0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f), 5);
    }

    function test_falseApprovals() public {
        c.mint(address(this),100);
        c.approve(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,10);
        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);
        vm.expectRevert();
        c.transferFrom(address(this),0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,15);
    }

    function test_failTransfer() public {
        c.mint(address(this), 20);
        vm.expectRevert();
        c.transfer(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 100);
    }
    function test_emit_tranfer() public{
        // c.mint(address(this),100);
        // vm.expectEmit(true, true, false,true);
        // emit Transfer(address(this),0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,10);
        // c.transfer(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,10);
        c.mint(address(this),100);
        vm.expectEmit(true, true, false, false);
        emit Transfer(address(this),0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f ,100);
        c.transfer(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,10);

    }

}

