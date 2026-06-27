//SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {Test, console} from "forge-std/Test.sol";
import {B, A} from "../src/SampleContract.sol";
import {Proxy_script} from "../script/ProxyScript.s.sol";

contract TestProxy is Test {
    B public b;
    A public a;
    Proxy_script public deployer;

    address spider = makeAddr("spider");

    function setUp() public {
        deployer = new Proxy_script();
        (b, a) = deployer.run();
    }

    function testaddressOfBandA() public {
        address a1 = address(a);
        address b1 = address(b);

        console.log("The address of A contract: ", a1);
        console.log("The address of B contract: ", b1);
    }

    function teststateofContractBChangesbyCall() public {
        vm.startPrank(spider);
        uint256 initialnumValueofContractB = b.num();
        console.log(
            "The inialNumValue of contract B: ",
            initialnumValueofContractB
        );
        uint256 initialnumValueofContractA = a.num();
        console.log(
            "The inialNumValue of contract A: ",
            initialnumValueofContractA
        );
        a.setVarbYCall(address(b), 12);
        uint256 finalnumvalueofContractB = b.num();
        console.log(
            "The final num value of contract B",
            finalnumvalueofContractB
        );
        uint256 finalnumvalueofContractA = a.num();
        console.log(
            "The final num value of contract A",
            finalnumvalueofContractA
        );

        vm.stopPrank();
        assertEq(finalnumvalueofContractB, 12);
        assert(finalnumvalueofContractA == 0);
    }

    function teststateofContractAChangesbyDelegateCall() public {
        vm.startPrank(spider);
        uint256 initialnumValueofContractB = b.num();
        console.log(
            "The inialNumValue of contract B: ",
            initialnumValueofContractB
        );
        uint256 initialnumValueofContractA = a.num();
        console.log(
            "The inialNumValue of contract A: ",
            initialnumValueofContractA
        );
        a.setVarbyDelegateCall(address(b), 45);
        uint256 finalnumvalueofContractB = b.num();
        console.log(
            "The final num value of contract B",
            finalnumvalueofContractB
        );
        uint256 finalnumvalueofContractA = a.num();
        console.log(
            "The final num value of contract A",
            finalnumvalueofContractA
        );

        vm.stopPrank();
        assertEq(finalnumvalueofContractB, 0);
        assertEq(finalnumvalueofContractA, 45);
    }
}
