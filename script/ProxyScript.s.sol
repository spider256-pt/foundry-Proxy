//SPDX-License-Identifier: MIT

pragma solidity ^0.8.24;

import {B, A} from "../src/SampleContract.sol";
import {Script, console} from "forge-std/Script.sol";

contract Proxy_script is Script {
    B public b;
    A public a;

    function run() external returns (B, A) {
        vm.startBroadcast();
        b = new B();
        a = new A();
        vm.stopBroadcast();
        return (b, a);
    }
}
