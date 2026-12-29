// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {CloockMoodNft} from "../../src/CloockMoodNft.sol";
import {DeployCloockMoodNft} from "../../script/DeployCloockMoodNft.s.sol";

contract FlipMoodTest is Test {
    CloockMoodNft nft;
    address user = makeAddr("user");

    function setUp() public {
        nft = new DeployCloockMoodNft().run();
        vm.prank(user);
        nft.mintNft();
    }

    function testOwnerCanFlipMood() public {
        string memory before = nft.tokenURI(0);
        vm.prank(user);
        nft.flipMood(0);
        assertNotEq(nft.tokenURI(0), before);
    }

    function testStrangerCannotFlipMood() public {
        assertEq(nft.ownerOf(0), user);
        vm.prank(makeAddr("stranger"));
        vm.expectRevert();
        nft.flipMood(0);
    }

    function testFlippingTwiceRestoresMood() public {
    string memory before = nft.tokenURI(0);
    vm.startPrank(user);
    nft.flipMood(0);
    nft.flipMood(0);
    vm.stopPrank();
    assertEq(nft.tokenURI(0), before);
}
}
