// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {SimpleStorage} from "../src/SimpleStorage.sol";

contract DeploySimpleStorage is Script{
    // This contract is used to deploy the SimpleStorage contract
    // and can be used to interact with it after deployment.
    
    function run () external returns (SimpleStorage) {
        vm.startBroadcast();
        SimpleStorage simpleStorage = new SimpleStorage();
        vm.stopBroadcast();
        return simpleStorage;
    }
    // address public simpleStorageAddress;

    // function deploy() public {
    //     SimpleStorage simpleStorage = new SimpleStorage();
    //     simpleStorageAddress = address(simpleStorage);
    // }

    // function getSimpleStorageAddress() public view returns (address) {
    //     return simpleStorageAddress;
    // }
}