// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

import {Test} from "forge-std/Test.sol";
import {DeployBasicNFT} from "../../script/DeployBasicNFT.s.sol";
import {BasicNft} from "../../src/BasicNft.sol";

contract BasicNftTest is Test {
    DeployBasicNFT public deployer;
    BasicNft public basicNft;
    address public USER = makeAddr("user");

    function setUp() public {
        deployer = new DeployBasicNFT();
        basicNft = deployer.run();
    }

    function testNameIsCorrect() public {
        string memory expectedName = "Dogie";
        string memory actualName = basicNft.name();
        assertEq(
            actualName,
            expectedName,
            "NFT name does not match expected value"
        );
    }

    function testCanMintAndHaveABalance() public {
        vm.startPrank(USER);
        basicNft.mintNFT("https://example.com/token/1");

        uint256 balance = basicNft.balanceOf(USER);

        vm.stopPrank();
        assertEq(balance, 1, "User should have a balance of 1 after minting");
        assertEq(basicNft.ownerOf(0), USER, "User should own token 0");
        assertEq(
            basicNft.tokenURI(0),
            "https://example.com/token/1",
            "Token URI should match the minted URI"
        );
    }
}
