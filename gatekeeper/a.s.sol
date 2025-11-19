pragma solidity ^0.8.0;
import "../src/a.sol";
import "../src/b.sol";
import {Script} from "forge-std/Script.sol";
contract Attack is Script {


    function run() external returns (address) {
        vm.startBroadcast();
        
        attack b=new attack();
        vm.stopBroadcast();
        return address(b);
    }
}