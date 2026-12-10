// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {MiniToken} from "../src/MiniToken.sol";

contract MiniTokenTest is Test {
    MiniToken public token;
    address public owner = makeAddr("owner");
    address public alice = makeAddr("alice");

    uint256 public constant INITIAL_SUPPLY = 1_000_000;

    function setUp() public {
        token = new MiniToken(INITIAL_SUPPLY, owner);
    }

    function test_InitialSupplyAssignedToOwner() public view {
        uint256 expected = INITIAL_SUPPLY * 10 ** token.decimals();
        assertEq(token.totalSupply(), expected);
        assertEq(token.balanceOf(owner), expected);
    }

    function test_OwnerCanMint() public {
        uint256 mintAmount = 500 * 10 ** token.decimals();

        vm.prank(owner);
        token.mint(alice, mintAmount);

        assertEq(token.balanceOf(alice), mintAmount);
    }

    function test_NonOwnerCannotMint() public {
        uint256 mintAmount = 500 * 10 ** token.decimals();

        vm.prank(alice);
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, alice));
        token.mint(alice, mintAmount);
    }

    function test_HolderCanBurn() public {
        uint256 burnAmount = 100 * 10 ** token.decimals();

        vm.prank(owner);
        token.burn(burnAmount);

        assertEq(token.balanceOf(owner), (INITIAL_SUPPLY * 10 ** token.decimals()) - burnAmount);
    }
}
